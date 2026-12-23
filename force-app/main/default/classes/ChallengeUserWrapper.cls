public class ChallengeUserWrapper {
    public Integer id;
    public String name;
    public String username;
    public String email;
    public address address;
    public String phone;
    public String website;
    public company company;

    public class geo {
        public String lat;
        public String lng;
    }

    public class address {
        public String street;
        public String suite;
        public String city;
        public String zipcode;
        public geo geo;
    }

    public class company {
        public String name;
        public String catchPhrase;
        public String bs;
    }

    public static ChallengeUserWrapper parse(String json) {
        return (ChallengeUserWrapper) System.JSON.deserialize(json, ChallengeUserWrapper.class);
    }
}