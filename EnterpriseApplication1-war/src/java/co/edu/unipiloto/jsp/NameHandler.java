/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package co.edu.unipiloto.jsp;
import java.time.LocalDate;
import java.time.Period;
/**
 *
 * @author afmon
 */
public class NameHandler {
    private String name;
    private String birthday;

    public NameHandler() {
        name = "";
        birthday = "";
        
    }

    public String getBirthday() {
        return birthday;
    }

    public void setBirthday(String birthday) {
        this.birthday = birthday;
    }    

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
    
    public int getAge(){
        if (birthday == null || birthday.isEmpty()){
            return 0;
        }
        LocalDate birthdate = LocalDate.parse(birthday);
        return Period.between(birthdate,LocalDate.now()).getYears();
    }
    
    
    
}
