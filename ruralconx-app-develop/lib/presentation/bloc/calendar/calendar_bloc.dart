import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/entities/discount.dart';
import 'package:ruralconx/utils/log.dart';
part 'calendar_event.dart';
part 'calendar_state.dart';

class CalendarBloc extends Bloc<CalendarEvent, CalendarState> {

  List<DateTime>? _selectedDays = [];
  List<Discount>? _discounts;

  CalendarBloc() : super(const Loaded()) {
    on<Init>(_onInit);
    on<SelectDate>(_onDaySelected);
  }

  Future<void> _onInit(Init event, Emitter<CalendarState> emit) async {
    emit(const Loaded());
    _selectedDays = event.selectedDays;
  }

  Future<void> _onDaySelected(SelectDate event, Emitter<CalendarState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(const Loaded());

    Discount? currentDiscount;
    String adviseMessage = "";
    String discountMessage = "";

    // Store discounts
    _discounts ??= event.discounts;

    // Check day
    if (_selectedDays!.contains(event.day)) {
      _selectedDays!.remove(event.day);
    } else {
      _selectedDays!.add(event.day);
    }

    // Check discount
    int? currentPriceKey = _getCurrentPriceKey(_selectedDays!.length);
    if (currentPriceKey != null) {
      for (Discount discount in _discounts!) {
        if (discount.numOfDays == currentPriceKey) {
          currentDiscount = discount;
          if (currentDiscount.numOfDays == 1) {
            discountMessage = "";
          }
          else {
            discountMessage = currentDiscount.getDiscountMessage();
          }
          break;
        }
      }
    }

    // Check advise
    int? nextPriceKey = _getNextPriceKey(_selectedDays!.length);
    if (nextPriceKey != null) {
      for (Discount price in _discounts!) {
        if (price.numOfDays == nextPriceKey) {
          Discount nextPrice = price;
          adviseMessage = nextPrice.getRemainingMessage(_selectedDays!.length);
        }
      }
    }

    //_selectedDay = event.day;

    emit(OnDateSelected(selectedDays: _selectedDays, currentDiscount: currentDiscount, adviseMessage: adviseMessage, discountMessage: discountMessage));
  }

  int? _getCurrentPriceKey(int currentDays) {
    int? currentKey;
    for (var price in _discounts!) {
      if (currentDays >= price.numOfDays) {
        currentKey = price.numOfDays;
      }
    }
    return currentKey;
  }

  int? _getNextPriceKey(int currentPriceKey) {
    int? nextKey;
    for (var price in _discounts!) {
      if (price.numOfDays > currentPriceKey) {
        nextKey = price.numOfDays;
        break;
      }
    }
    return nextKey;
  }



}
