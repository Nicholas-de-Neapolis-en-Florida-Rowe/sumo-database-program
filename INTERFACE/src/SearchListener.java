import java.awt.event.*;
import java.sql.SQLException;
import java.util.ArrayList;
import javax.swing.*;
import javax.swing.table.DefaultTableModel;

public class SearchListener implements ActionListener{
    private JTextField searchField;
    private DefaultTableModel model;
    private String queryType;
    private JTextField dayField;

    public SearchListener(JTextField searchField, DefaultTableModel model, String queryType){
        this.searchField=searchField;
        this.model=model;
        this.queryType=queryType;
    }

    public SearchListener(JTextField searchField,
                      DefaultTableModel model,
                      String queryType,
                      JTextField dayField) {
    this(searchField, model, queryType);
    this.dayField = dayField;
    }

    public void actionPerformed(ActionEvent e){
        String input = searchField.getText().trim();
        if(input.isEmpty()){
            JOptionPane.showMessageDialog(null, "Enter a name");
            return;
        }
        try{
            switch(queryType){
            case "General":
                ArrayList<Object[]> results1=Queries.getGeneralInfo(input);
                model.setRowCount(0);
                for (Object[] row:results1){
                    model.addRow(row);
                }
                break;
            case "Achievements":
                ArrayList<Object[]> results2=Queries.getAchievements(input);
                model.setRowCount(0);
                for (Object[] row:results2){
                    model.addRow(row);
                }
                break;
            case "Rikishi":
                ArrayList<Object[]> results3=Queries.getBoutsPerRikishi(input);
                model.setRowCount(0);
                for (Object[] row:results3){
                    model.addRow(row);
                }
                break;
            case "Basho":
                String day = dayField.getText().trim();
                ArrayList<Object[]> results4=Queries.getBoutsPerBasho(input, day);
                model.setRowCount(0);
                for (Object[] row:results4){
                    model.addRow(row);
                }
                break;           
        }
        }
        catch (SQLException | com.datastax.oss.driver.api.core.DriverException | NumberFormatException ex) {
            JOptionPane.showMessageDialog(null, ex.getMessage());
            }        
    }
}
