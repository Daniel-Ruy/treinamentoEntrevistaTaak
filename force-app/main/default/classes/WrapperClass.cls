public class WrapperClass {
    public Integer id;
    public String name;
    public String username;
    public String email;
    public address address;
    public company company;


    public class address {
        public String city;
    }

    public class company {
        public String name;
    }

    public static WrapperClass parse(String json) {
        return (WrapperClass) System.JSON.deserialize(json, WrapperClass.class);
    }
}