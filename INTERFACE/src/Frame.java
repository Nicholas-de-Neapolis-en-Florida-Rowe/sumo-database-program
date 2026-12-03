import java.awt.BorderLayout;
import java.awt.CardLayout;
import java.awt.FlowLayout;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;

public class Frame extends JFrame{
    public Frame(){
        super("Sumo Database");
        this.setLayout(new BorderLayout());
        JPanel northPanel=new JPanel();
        this.add(northPanel, BorderLayout.NORTH);
        JPanel centralPanel=new JPanel();
        this.add(centralPanel, BorderLayout.CENTER);
        northPanel.setLayout(new FlowLayout());
        JButton genInfo=new JButton("General Info");
        JButton achievements=new JButton("Achievements");
        JButton boutsPerRikishi=new JButton("Bouts per Rikishi");
        JButton boutsPerBasho=new JButton("Bouts per Basho");
        northPanel.add(genInfo);
        northPanel.add(achievements);
        northPanel.add(boutsPerRikishi);
        northPanel.add(boutsPerBasho);

        CardLayout cardLayout=new CardLayout();
        centralPanel.setLayout(cardLayout);
        JPanel genInfoPanel=new JPanel(new BorderLayout());
        JPanel achievementsPanel=new JPanel(new BorderLayout());
        JPanel boutsPerRikishiPanel=new JPanel(new BorderLayout());
        JPanel boutsPerBashoPanel=new JPanel(new BorderLayout());
        centralPanel.add(genInfoPanel, "General");
        centralPanel.add(achievementsPanel, "Achievements");
        centralPanel.add(boutsPerRikishiPanel, "Rikishi");
        centralPanel.add(boutsPerBashoPanel, "Basho");
        
        
        JLabel genInfoLabel=new JLabel("General Information");
        JLabel achievementsLabel=new JLabel("Achievements");
        JLabel boutsPerRikishiLabel=new JLabel("Bouts per Rikishi");
        JLabel boutsPerBashoLabel=new JLabel("Bouts per Basho");
        

        //NavigationListener
        genInfo.addActionListener(new NavigationListener(cardLayout, centralPanel, "General"));
        achievements.addActionListener(new NavigationListener(cardLayout, centralPanel, "Achievements"));
        boutsPerRikishi.addActionListener(new NavigationListener(cardLayout, centralPanel, "Rikishi"));
        boutsPerBasho.addActionListener(new NavigationListener(cardLayout, centralPanel, "Basho"));

        genInfoPanel.add(genInfoLabel, BorderLayout.NORTH);
        achievementsPanel.add(achievementsLabel, BorderLayout.NORTH);
        boutsPerRikishiPanel.add(boutsPerRikishiLabel, BorderLayout.NORTH);
        boutsPerBashoPanel.add(boutsPerBashoLabel, BorderLayout.NORTH);

        //genInfo
        genInfoLabel.setHorizontalAlignment(SwingConstants.CENTER);
        JPanel queryPanel1 = new JPanel(new BorderLayout());
        genInfoPanel.add(queryPanel1, BorderLayout.CENTER);
        JPanel searchPanel1 = new JPanel(new FlowLayout());
        queryPanel1.add(searchPanel1, BorderLayout.NORTH);
        JLabel searchLabel1=new JLabel("Search for Rikishi:");
        JTextField searchField1=new JTextField(25);
        JButton searchButton1=new JButton("Search");
        searchPanel1.add(searchLabel1);
        searchPanel1.add(searchField1);
        searchPanel1.add(searchButton1);
        String[] columns1 = {
            "ID",
            "Shikona",
            "Current Rank",
            "Heya",
            "Shusshin",
            "Birth Date",
            "Hatsu",
            "Height/Weight",
            "History"
        };
        DefaultTableModel model1=new DefaultTableModel(columns1, 0);
        JTable table1=new JTable(model1);
        JScrollPane scrollPane1=new JScrollPane(table1);
        queryPanel1.add(scrollPane1, BorderLayout.CENTER);

        
        //Achievements
        achievementsLabel.setHorizontalAlignment(SwingConstants.CENTER);
        JPanel queryPanel2 = new JPanel(new BorderLayout());
        achievementsPanel.add(queryPanel2, BorderLayout.CENTER);
        JPanel searchPanel2 = new JPanel(new FlowLayout());
        queryPanel2.add(searchPanel2, BorderLayout.NORTH);
        JLabel searchLabel2=new JLabel("Search for Basho:");
        JTextField searchField2=new JTextField(25);
        JButton searchButton2=new JButton("Search");
        searchPanel2.add(searchLabel2);
        searchPanel2.add(searchField2);
        searchPanel2.add(searchButton2);
        String[] columns2={"Achievement",
                            "Shikona"
                            };
        DefaultTableModel model2=new DefaultTableModel(columns2, 0);
        JTable table2=new JTable(model2);
        JScrollPane scrollPane2=new JScrollPane(table2);
        queryPanel2.add(scrollPane2, BorderLayout.CENTER);

        //Bouts per Rikishi
        boutsPerRikishiLabel.setHorizontalAlignment(SwingConstants.CENTER);
        JPanel queryPanel3 = new JPanel(new BorderLayout());
        boutsPerRikishiPanel.add(queryPanel3, BorderLayout.CENTER);
        JPanel searchPanel3 = new JPanel(new FlowLayout());
        queryPanel3.add(searchPanel3, BorderLayout.NORTH);
        JLabel searchLabel3=new JLabel("Search for Rikishi:");
        JTextField searchField3=new JTextField(25);
        JButton searchButton3=new JButton("Search");
        searchPanel3.add(searchLabel3);
        searchPanel3.add(searchField3);
        searchPanel3.add(searchButton3);
        String[] columns3={"Basho Date", "Day", "Opponent", "Result", "R1_record", "Kimarite"};
        DefaultTableModel model3=new DefaultTableModel(columns3, 0);
        JTable table3=new JTable(model3);
        JScrollPane scrollPane3=new JScrollPane(table3);
        queryPanel3.add(scrollPane3, BorderLayout.CENTER);

        //Bouts per Basho
        boutsPerBashoLabel.setHorizontalAlignment(SwingConstants.CENTER);
        JPanel queryPanel4 = new JPanel(new BorderLayout());
        boutsPerBashoPanel.add(queryPanel4, BorderLayout.CENTER);
        JPanel searchPanel4 = new JPanel(new FlowLayout());
        queryPanel4.add(searchPanel4, BorderLayout.NORTH);
        JLabel searchLabel4=new JLabel("Search for Basho:");
        JTextField searchField4=new JTextField(25);
        JTextField dayField = new JTextField(5);
        JButton searchButton4=new JButton("Search");
        searchPanel4.add(searchLabel4);
        searchPanel4.add(searchField4);
        searchPanel4.add(searchButton4);
        searchPanel4.add(new JLabel("Day (optional):"));
        searchPanel4.add(dayField);
        String[] columns4={"Day", "Rikishi 1", "Rikishi 2", "Result", "R1_Record", "Kimarite"};
        DefaultTableModel model4=new DefaultTableModel(columns4, 0);
        JTable table4=new JTable(model4);
        JScrollPane scrollPane4=new JScrollPane(table4);
        queryPanel4.add(scrollPane4, BorderLayout.CENTER);


        //SearchListener
        searchButton1.addActionListener(new SearchListener(searchField1, model1, "General"));
        searchButton2.addActionListener(new SearchListener(searchField2, model2, "Achievements"));
        searchButton3.addActionListener(new SearchListener(searchField3, model3, "Rikishi"));
        searchButton4.addActionListener(new SearchListener(searchField4, model4, "Basho", dayField));














        this.setSize(800, 600);
        this.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        this.setLocationRelativeTo(null);
        this.setVisible(true);
    }
}
