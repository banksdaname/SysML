package VanPowerTest {
    part def Battery;
    part def SolarPanel;
    part def Van {
        part battery : Battery;
        part panel : SolarPanel;
    }
}