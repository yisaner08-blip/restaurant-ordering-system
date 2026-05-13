package com.restaurant.service.impl;

import com.restaurant.dao.TableMapper;
import com.restaurant.entity.Table;
import com.restaurant.service.TableService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 餐桌Service实现类
 */
@Service
@Transactional
public class TableServiceImpl implements TableService {
    
    @Autowired
    private TableMapper tableMapper;
    
    @Override
    public Table getTableById(Integer tableId) {
        return tableMapper.selectById(tableId);
    }
    
    @Override
    public List<Table> getAllTables() {
        return tableMapper.selectAll();
    }
    
    @Override
    public List<Table> getTablesByStatus(Integer status) {
        return tableMapper.selectByStatus(status);
    }
    
    @Override
    public int addTable(Table table) {
        return tableMapper.insert(table);
    }
    
    @Override
    public int updateTable(Table table) {
        return tableMapper.update(table);
    }
    
    @Override
    public int updateTableStatus(Integer tableId, Integer status) {
        return tableMapper.updateStatus(tableId, status);
    }
    
    @Override
    public int deleteTable(Integer tableId) {
        return tableMapper.deleteById(tableId);
    }
    
    @Override
    public List<Table> getAvailableTables() {
        return tableMapper.selectByStatus(0); // 0-空闲
    }
    
    @Override
    public boolean isTableAvailable(Integer tableId) {
        Table table = tableMapper.selectById(tableId);
        return table != null && table.getStatus() == 0; // 0-空闲
    }
}
