package edu.student.controller;

import edu.student.entity.Student;
import edu.student.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/student")
public class StudentController {

    @Autowired
    private StudentService studentService;

    // 列表页（支持搜索）
    @GetMapping("/list")
    public String list(@RequestParam(value = "keyword", required = false) String keyword, Model model) {
        if (keyword != null && !keyword.trim().isEmpty()) {
            model.addAttribute("students", studentService.search(keyword));
            model.addAttribute("keyword", keyword);
        } else {
            model.addAttribute("students", studentService.getAll());
        }
        return "list";
    }

    // 去添加页
    @GetMapping("/add")
    public String addPage() {
        return "add";
    }

    // 保存学生
    @PostMapping("/save")
    public String save(Student student, RedirectAttributes ra) {
        studentService.add(student);
        ra.addFlashAttribute("msg", "添加成功");
        return "redirect:/student/list";
    }

    // 去编辑页
    @GetMapping("/edit/{id}")
    public String editPage(@PathVariable Integer id, Model model) {
        model.addAttribute("student", studentService.getById(id));
        return "edit";
    }

    // 更新学生
    @PostMapping("/update")
    public String update(Student student, RedirectAttributes ra) {
        studentService.edit(student);
        ra.addFlashAttribute("msg", "修改成功");
        return "redirect:/student/list";
    }

    // 删除学生
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id, RedirectAttributes ra) {
        studentService.delete(id);
        ra.addFlashAttribute("msg", "删除成功");
        return "redirect:/student/list";
    }

    // 主页跳转
    @GetMapping("/")
    public String home() {
        return "redirect:/student/list";
    }
}
