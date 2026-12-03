import java.awt.*;
import java.awt.event.*;

import javax.swing.JPanel;

public class NavigationListener implements ActionListener{
    private CardLayout cardLayout;
    private JPanel centralPanel;
    private String cardName;

    public NavigationListener(CardLayout cardLayout, JPanel centralPanel, String cardName){
            this.cardLayout=cardLayout;
            this.centralPanel=centralPanel;
            this.cardName=cardName;
        }

    public void actionPerformed(ActionEvent e){
        cardLayout.show(centralPanel, cardName);
    }
}
