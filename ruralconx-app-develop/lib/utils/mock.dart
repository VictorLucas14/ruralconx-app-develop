import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/day.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/domain/entities/payment_method.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/entities/review.dart';
import 'package:ruralconx/domain/entities/suggestion.dart';
import 'package:ruralconx/utils/constants.dart';

class Mock {

  static List<String> getGender() {
    return [
      'Masculino',
      'Femenino',
      'Otro',
      'Prefiero no decirlo',
    ];
  }

  static List<String> getSector() {
    return [
      'Sector 1',
      'Sector 2',
      'Sector 3',
      'Sector 4',
      'Sector 5',
      'Sector 6',
      'Sector 7',
      'Sector 8',
      'Sector 9',
    ];
  }

  static List<String> getLocations() {
    return [
      'Andalucía',
      'Aragon',
      'Asturias',
      'Cantabria',
      'Castilla-La Mancha',
      'Castilla y León',
      'Cataluña',
      'Extremadura',
      'Galicia',
      'Islas Baleares',
      'Islas Canarias',
      'Madrid',
      'Murcia',
      'Navarra',
      'País Vasco',
      'Valencia',
    ];
  }

  static List<Space> getSpaces() {
    return [
      Space(
          id: "1",
          name: "Somewhere in Stockholm",
          description:
              "Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old.",
          street: "",
          city: "Tres Cantos, Madrid",
          type: 1,
          rate: 45,
          images: ["https://magazine.caser.es/wp-content/uploads/2024/08/444-825x483.jpg"],
          facilities: ["WiFi", "Bathroom", "Food"]),
      Space(
          id: "2",
          name: "Salted Caramel Ice Cream",
          description:
              " If you are going to use a passage of Lorem Ipsum, you need to be sure there isn't anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.",
          street: "",
          city: "Alcobendas, Madrid",
          type: 2,
          rate: 39,
          images: ["https://www.impress-group.com/wp-content/uploads/2020/02/coworking.jpg"],
          facilities: ["WiFi", "Bathroom", "Food"]),
      Space(
          id: "3",
          name: "Circles",
          description:
              "It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.",
          street: "",
          city: "Moncloa, Madrid",
          type: 1,
          rate: 42,
          images: ["https://image.workin.space/wijpeg-d10h4q44i7k0zzzaz4i2dlbnr/digiespace-coworking-alcobendas-0007_standard.jpg"],
          facilities: ["WiFi", "Bathroom", "Food"]),
      Space(
          id: "4",
          name: "Monteperdido",
          description: "",
          street: "",
          city: "Chamberí, Madrid",
          type: 3,
          rate: 40,
          images: ["https://www.ceupe.do/images/easyblog_articles/298/coworking.jpg"],
          facilities: ["WiFi", "Bathroom", "Food"]),
      Space(
          id: "5",
          name: "Daisy",
          description:
              "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
          street: "",
          city: "Carabanchel, Madrid",
          type: 2,
          rate: 35,
          images: ["https://www.firstworkplaces.com/wp-content/uploads/2024/10/BR-Zonas-Comunes-Sants-3-1024x683.jpg"],
          facilities: ["WiFi", "Bathroom", "Food"]),
    ];
  }

  static List<Review> getReviews() {
    return [
      Review(1, "", "Sergio", 35, "20/10/22",
          "Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs. The passage is attributed to an unknown typesetter in the 15th century who is thought to have scrambled parts of Cicero's De Finibus Bonorum et Malorum for use in a type specimen book. "),
      Review(2, "", "Sergio", 35, "20/10/22",
          "Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs. The passage is attributed to an unknown typesetter in the 15th century who is thought to have scrambled parts of Cicero's De Finibus Bonorum et Malorum for use in a type specimen book. "),
      Review(3, "", "Sergio", 35, "20/10/22",
          "Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs. The passage is attributed to an unknown typesetter in the 15th century who is thought to have scrambled parts of Cicero's De Finibus Bonorum et Malorum for use in a type specimen book. "),
      Review(4, "", "Sergio", 35, "20/10/22",
          "Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs. The passage is attributed to an unknown typesetter in the 15th century who is thought to have scrambled parts of Cicero's De Finibus Bonorum et Malorum for use in a type specimen book. "),
      Review(5, "", "Sergio", 35, "20/10/22",
          "Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs. The passage is attributed to an unknown typesetter in the 15th century who is thought to have scrambled parts of Cicero's De Finibus Bonorum et Malorum for use in a type specimen book. "),
    ];
  }

  static List<Suggestion> getSuggestions() {
    return [
      Suggestion(1, "Somewhere in Stockholm", Constants.suggestionFav),
      Suggestion(2, "Salted Caramel Ice Cream", Constants.suggestionFav),
      Suggestion(3, "Circles", Constants.suggestionHistory),
      Suggestion(4, "Monteperdido", Constants.suggestionHistory),
      Suggestion(5, "Daisy", Constants.suggestionFav),
    ];
  }

  static List<Day> getDays() {
    return [
      Day(DateTime.utc(1900, 1, 1), [], false),
      Day(DateTime.utc(1900, 1, 1), [], false),
      Day(DateTime.utc(1900, 1, 1), [], false),
      Day(DateTime.utc(1900, 1, 1), [], false),
      Day(DateTime.utc(1900, 1, 1), [], false),
    ];
  }

  static List<String> getNews() {
    return [
      "https://i0.wp.com/www.thecoffeecompass.com/wp-content/uploads/IMG_0712.jpg",
      "https://i0.wp.com/www.thecoffeecompass.com/wp-content/uploads/IMG_0712.jpg",
      "https://i0.wp.com/www.thecoffeecompass.com/wp-content/uploads/IMG_0712.jpg",
      "https://i0.wp.com/www.thecoffeecompass.com/wp-content/uploads/IMG_0712.jpg",
    ];
  }

  static List<PaymentMethod> getPaymentMethods() {
    return [
      PaymentMethod("", "", ""),
      PaymentMethod("", "Google Pay", ""),
      PaymentMethod("Sergio Lopez", "4444123456781234", "03/27"),
      PaymentMethod("Sergio Lopez", "5555555555555555", "03/21"),
    ];
  }

  static List<Booking> getMyBookings() {
    return [
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "01/01/2025", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "02/01/2025", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "03/01/2025", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "04/01/2025", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "01/02/2025", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "02/02/2025", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "03/02/2025", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "04/02/2025", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
    ];
  }

  static List<Booking> getMyPreviousBookings() {
    return [
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "01/01/2024", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "04/01/2024", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "02/02/2024", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "03/02/2024", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
      Booking(id: "1", spaceId: "1", spaceName: "Espacio 1", spaceImage: "", creationDate: "", reservationDate: "31/03/2024", userId: "1", seatId: "1", seatPrice: 3.5, isPaid: true),
    ];
  }

}
