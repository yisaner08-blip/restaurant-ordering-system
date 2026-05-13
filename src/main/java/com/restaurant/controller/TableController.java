package com.restaurant.controller;

import com.restaurant.entity.Table;
import com.restaurant.service.TableService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 餐桌Controller
 */
@Controller
@RequestMapping("/table")
public class TableController {
    
    @Autowired
    private TableService tableService;
    
    /**
     * 餐桌列表（前台）
     */
    @RequestMapping("/list")
    public String list(Model model) {
        List<Table> tables = tableService.getAllTables();
        model.addAttribute("tables", tables);
        return "table/list";
    }
    
    /**
     * 可视化桌位状态（创新功能）
     */
    @RequestMapping("/visual")
    public String visual(Model model) {
        List<Table> tables = tableService.getAllTables();
        model.addAttribute("tables", tables);
        return "table/visual";
    }
    
    /**
     * 获取可用餐桌（AJAX）
     */
    @RequestMapping("/available")
    @ResponseBody
    public List<Table> available() {
        return tableService.getAvailableTables();
    }
    
    /**
     * 更新桌位状态（AJAX）
     */
    @RequestMapping("/updateStatus")
    @ResponseBody
    public Map<String, Object> updateStatus(Integer id, Integer status) {
        Map<String, Object> result = new HashMap<>();
        int count = tableService.updateTableStatus(id, status);
        if (count > 0) {
            result.put("success", true);
            result.put("msg", "更新成功");
        } else {
            result.put("success", false);
            result.put("msg", "更新失败");
        }
        return result;
    }
    
    /**
     * 餐桌管理（后台）
     */
    @RequestMapping("/admin/list")
    public String adminList(Model model) {
        List<Table> tables = tableService.getAllTables();
        model.addAttribute("tables", tables);
        return "admin/table/list";
    }
    
    /**
     * 添加餐桌（后台）
     */
    @RequestMapping(value = "/admin/add", method = RequestMethod.GET)
    public String addPage() {
        return "admin/table/add";
    }
    
    /**
     * 保存餐桌
     */
    @RequestMapping(value = "/admin/add", method = RequestMethod.POST)
    public String add(Table table, Model model) {
        int result = tableService.addTable(table);
        if (result > 0) {
            model.addAttribute("msg", "添加成功");
        } else {
            model.addAttribute("error", "添加失败");
        }
        return "redirect:/table/admin/list";
    }
    
    /**
     * 编辑餐桌
     */
    @RequestMapping(value = "/admin/edit", method = RequestMethod.GET)
    public String editPage(Integer id, Model model) {
        Table table = tableService.getTableById(id);
        model.addAttribute("table", table);
        return "admin/table/edit";
    }
    
    /**
     * 更新餐桌
     */
    @RequestMapping(value = "/admin/edit", method = RequestMethod.POST)
    public String edit(Table table, Model model) {
        int result = tableService.updateTable(table);
        if (result > 0) {
            model.addAttribute("msg", "更新成功");
        } else {
            model.addAttribute("error", "更新失败");
        }
        return "redirect:/table/admin/list";
    }
    
    /**
     * 删除餐桌
     */
    @RequestMapping("/admin/delete")
    public String delete(Integer id) {
        tableService.deleteTable(id);
        return "redirect:/table/admin/list";
    }
}
