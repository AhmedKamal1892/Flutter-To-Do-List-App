import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/model/favourite_model.dart';
import 'package:to_do_list/pages/favourite_screen/favourite_screen.dart';
import 'package:to_do_list/pages/tasks_screen/tasks_screen_widget/drawer_widget.dart';
import 'package:to_do_list/pages/tasks_screen/tasks_screen_widget/maintextformfield.dart';
import 'package:to_do_list/pages/tasks_screen/tasks_screen_widget/two_cards_widget.dart';
import 'package:to_do_list/pages/tasks_screen/tasks_screen_widget/updated_textformfield.dart';

class TaskScreen extends StatefulWidget {
  final String name;
  const TaskScreen({super.key, required this.name});
  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  List<String> tasks = [];
  List<bool> checkedTasks = [];
  String? taskValue;
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _updatedFormKey = GlobalKey<FormState>();
  int? _editingMode;
  int totalTasks = 0;
  int remainingTasks = 0;
  late final FocusNode focusNode;
  @override
  void initState() {
    focusNode = FocusNode();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: Text(
            'Tasks To Do !',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        drawer: DrawerWidget(
            nameDrawer: widget.name, builder: (context) => FavouritesScreen()),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TwoCardsWidget(
                      firstCardText: totalTasks,
                      secondCardText: remainingTasks),
                ),
                Form(
                  key: _formKey,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      MainTextFormField(
                          focusNode: focusNode,
                          textEditor: _controller,
                          onSaved: (newValue) => taskValue = newValue),
                      const SizedBox(width: 30),
                      ElevatedButton(
                          onPressed: () {
                            final isValidDisplay =
                                _formKey.currentState?.validate() ?? false;
                            if (isValidDisplay) {
                              setState(() {
                                _formKey.currentState?.save();
                                tasks.add(_controller.text.trim());
                                totalTasks++;
                                remainingTasks++;
                                checkedTasks.add(false);
                                _controller.clear();
                              });
                              // FocusScope.of(context).unfocus();
                              focusNode.unfocus();
                            }
                          },
                          child: Text(
                            'Add',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ))
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                          contentPadding: EdgeInsets.all(0),
                          title: (_editingMode != index)
                              ? Card(
                                  color: Colors.teal,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10))),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        tasks[index],
                                        style: TextStyle(
                                            decoration: (checkedTasks[index])
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationThickness: 3,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Consumer<FavouriteModel>(
                                          builder: (context, favor, _) {
                                        return IconButton(
                                            onPressed: () {
                                              if (favor.favouriteList
                                                  .contains(tasks[index])) {
                                                favor.removeFavourite(
                                                    tasks[index]);
                                                return;
                                              }
                                              favor.addFavourite(tasks[index]);
                                            },
                                            icon: (favor.favouriteList
                                                    .contains(tasks[index]))
                                                ? Icon(Icons.favorite,
                                                    color: Colors.red)
                                                : Icon(Icons.favorite_outline));
                                      })
                                    ],
                                  ),
                                )
                              : Form(
                                  key: _updatedFormKey,
                                  child: Row(
                                    children: [
                                      UpdatedTextformfield(
                                          onSaved: (newValue) =>
                                              tasks[index] = newValue!),
                                      const SizedBox(width: 5),
                                      TextButton(
                                          style: ButtonStyle(
                                              backgroundColor:
                                                  WidgetStatePropertyAll(
                                                      Colors.lightGreen)),
                                          onPressed: () {
                                            final isUpdatedTaskValid =
                                                _updatedFormKey.currentState
                                                        ?.validate() ??
                                                    false;
                                            if (isUpdatedTaskValid) {
                                              setState(() {
                                                _updatedFormKey.currentState
                                                    ?.save();
                                                _editingMode = null;
                                                FocusScope.of(context)
                                                    .unfocus();
                                              });
                                            }
                                          },
                                          child: Text(
                                            'Submit',
                                            style:
                                                TextStyle(color: Colors.white),
                                          )),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      TextButton(
                                        style: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll(
                                                  Colors.red),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            _editingMode = null;
                                          });
                                        },
                                        child: Text(
                                          'Cancel',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                  onPressed: () {
                                    setState(() {
                                      checkedTasks[index] =
                                          !checkedTasks[index];
                                      if (checkedTasks[index]) {
                                        remainingTasks--;
                                      } else {
                                        remainingTasks++;
                                      }
                                    });
                                  },
                                  icon: Icon(
                                    Icons.check_box,
                                    color: (checkedTasks[index] == true)
                                        ? Colors.green
                                        : null,
                                  )),
                              IconButton(
                                  color: Colors.yellow,
                                  onPressed: () {
                                    setState(() {
                                      _editingMode = index;
                                    });
                                  },
                                  icon: Icon(Icons.edit)),
                              IconButton(
                                  color: Colors.red,
                                  onPressed: () {
                                    if (_editingMode == null) {
                                      setState(() {
                                        tasks.removeAt(index);
                                        if (checkedTasks[index] == false) {
                                          remainingTasks--;
                                        }
                                        checkedTasks.removeAt(index);
                                        totalTasks--;
                                      });
                                    }
                                  },
                                  icon: Icon(Icons.delete)),
                            ],
                          ));
                    },
                  ),
                )
              ],
            ),
          ),
        ));
  }
}






























 // favouriteSelected.add(false);
                                      //  favouriteSelected.removeAt(index);
//  List<bool> favouriteSelected = [];
//List<String> favouritesPageOne = [];

 // setState(() {
                                          //   favouriteSelected[index] =
                                          //       !favouriteSelected[index];
                                          //   if (favouriteSelected[index]) {
                                          //     favouritesPageOne
                                          //         .add(tasks[index]);
                                          //   } else {
                                          //     favouritesPageOne
                                          //         .remove(tasks[index]);
                                          //   }
                                          // });