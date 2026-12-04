// actions: [
//   Selector<NewNoteController, bool>(
//     selector: (context, newNoteController) =>
//         newNoteController.readOnly,
//     builder: (context, readOnly, child) =>
//         NoteIconButtonOutlined(
//           icon: newNoteController.readOnly
//               ? FontAwesomeIcons.pen
//               : FontAwesomeIcons.bookOpen,
//           onPressed: () {},
//         ),
//   ),
//   Padding(
//     padding: const EdgeInsets.all(8.0),
//     child: Selector<NewNoteController, bool>(
//       selector: (_, newNoteController) =>
//           newNoteController.canSaveNote,
//       builder: (_, canSaveNote, _) =>
//           NoteIconButtonOutlined(
//             icon: FontAwesomeIcons.check,
//             onPressed: canSaveNote
//                 ? () {
//                     newNoteController.content =
//                         fleatherController
//                             .document;
//                     newNoteController.saveNote(
//                       context,
//                     );
//                     Navigator.pop(context);
//                   }
//                 : null,
//           ),
//     ),
//   ),
// ],
