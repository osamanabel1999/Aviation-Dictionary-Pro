// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

// =========================================================================
// AVIATION DICTIONARY PRO - COMPLETE PILOT DATASET (1,241 VERIFIED TERMS)
// =========================================================================
final List<Map<String, String>> aviationData = [
  {
    "acronym": "A.ICE",
    "meaning": "Anti-ice, Anti-icing",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "A/BRK",
    "meaning": "Autobrake",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "A/C",
    "meaning": "Aircraft",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "A/G",
    "meaning": "Air to Ground",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "A/S",
    "meaning": "Airspeed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "A/SKID",
    "meaning": "Anti-Skid",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "A/STAB",
    "meaning": "Auto Stabilizer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "A/THR",
    "meaning": "Autothrust",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AAC",
    "meaning": "Airline Administrative Communications",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AADC",
    "meaning": "Analog Air Data Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AAL",
    "meaning": "Above Aerodrome Level",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AAP",
    "meaning": "Additional Attendant Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AAR",
    "meaning": "Air-to-Air Refueling | Airport Acceptance Rate",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ABCM",
    "meaning": "Alternate Brake Control Manifold",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ABM",
    "meaning": "APU Build-up Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ABS",
    "meaning": "Autobrake System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ABSELV",
    "meaning": "Alternate Brake Selector Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AC",
    "meaning": "Advisory Circular | Alternating Current | Convective Outlook",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ACARS",
    "meaning": "Aircraft Communication Addressing and Reporting System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ACAS",
    "meaning": "Airborne Collision Avoidance System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ACC",
    "meaning": "Area Control Centre | Active Clearance Control",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ACCEL",
    "meaning": "Acceleration/Accelerate",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ACE",
    "meaning": "Altimeter Control Equipment",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ACG",
    "meaning": "Aircraft Center of Gravity",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ACL",
    "meaning": "Aircraft Configuration List",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ACM",
    "meaning":
        "Aircraft Conversion Manual | Abbreviated Component Maintenance Manual | Aircraft Configuration Matrix",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ACMP",
    "meaning": "Airframe Condition Monitoring Procedure",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ACMS",
    "meaning": "Aircraft Condition Monitoring System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ACN",
    "meaning": "Aircraft Classification Number",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ACO",
    "meaning": "Airworthiness Certification Office",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ACP",
    "meaning": "Altimeter Check Point | Area Call Panel | Audio Control Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ACR",
    "meaning": "Avionics Communication Router",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ACS",
    "meaning": "Airman Certification Standard",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ACSC",
    "meaning": "Air Conditioning System Controller",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AD",
    "meaning": "Airworthiness Directive | Aerodrome",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ADB",
    "meaning": "Airport Database | Aeronautical Database",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ADC",
    "meaning": "Air Data Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ADDS",
    "meaning": "Aviation Digital Data Services (NOAA)",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ADF",
    "meaning": "Automatic Direction Finder",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ADG",
    "meaning": "Air Driven Generator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ADI",
    "meaning": "Attitude Director Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ADIRS",
    "meaning": "Air Data/Inertial Reference System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ADIRU",
    "meaning": "Air Data/Inertial Reference Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ADIZ",
    "meaning": "Air Defense Identification Zone",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ADM",
    "meaning": "Aeronautical Decision Making",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ADOPT",
    "meaning": "Airbus Design and Operational Philosophy in Training",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ADPM",
    "meaning": "Aircraft Deactivation Procedures Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ADR",
    "meaning": "Advisory Route | Air Data Reference",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ADS",
    "meaning": "Automatic Dependent Surveillance | Air Data System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ADS-B",
    "meaning": "Automatic Dependent Surveillance-Broadcast",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AEB",
    "meaning": "Airline Engineering Bulletin",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AF",
    "meaning": "DME Arc to Fixed Waypoint",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AFCS",
    "meaning": "Automatic Flight Control System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AFECU",
    "meaning": "Automatic Fire Extinguishing Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AFIS",
    "meaning": "Airline In Flight Information System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AFM",
    "meaning": "Aircraft Flight Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AFMC",
    "meaning": "Auxiliary Fuel Management Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AFS",
    "meaning": "Automatic Flight System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AGC",
    "meaning": "APU Generator Contactor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AGE",
    "meaning": "Aircraft Ground Equipment",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AGL",
    "meaning": "Above Ground Level",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AGS",
    "meaning": "Air Generation System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AGU",
    "meaning": "Air Generation Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AGW",
    "meaning": "Actual Gross Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "AHRS",
    "meaning": "Attitude and Heading Reference System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AHRU",
    "meaning": "Attitude and Heading Reference Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AI",
    "meaning": "Anti-Icing",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AIDS",
    "meaning": "Aircraft Integrated Data System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AIG",
    "meaning": "Accident Investigation",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AIL",
    "meaning": "Aileron",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AIM",
    "meaning":
        "Aeronautical Information Manual | Aircraft Integrated Maintenance",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AIM-FANS",
    "meaning": "Airbus Interoperable Modular - Future Air Navigation System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AIP",
    "meaning":
        "Attendant Indication Panel | Aeronautical Information Publication",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AIR",
    "meaning": "Aircraft Inspection Report",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AIRCOND",
    "meaning": "Air Conditioning",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AIRMET",
    "meaning": "Airmen's Meteorological Information",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AIS",
    "meaning": "Aeronautical Information Service",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AKTR",
    "meaning": "Airman Knowledge Test Report",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ALD",
    "meaning": "Available Landing Distance",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ALS",
    "meaning": "Approach Light System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ALT",
    "meaning": "Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ALT ACQ",
    "meaning": "Altitude Acquire",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ALTM",
    "meaning": "Altimeter",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ALTN",
    "meaning": "Alternate, Alternative",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ALTU",
    "meaning": "Annunciator Light Test Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AMDB",
    "meaning": "Airport Mapping Database",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AME",
    "meaning": "Aviation Medical Examiner",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AMM",
    "meaning": "Aircraft Maintenance Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AMS",
    "meaning": "Air-ground Message Server",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AN",
    "meaning": "Air Navigation",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ANN",
    "meaning": "Annunciator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ANN LT",
    "meaning": "Annunciator Light",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ANSA",
    "meaning": "At Nearest Suitable Airport",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ANU",
    "meaning": "Airplane Nose Up",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AOA",
    "meaning": "Angle of Attack",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "AOAS",
    "meaning": "Angle of Attack Sensor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AOC",
    "meaning": "Airline Operational Control | Air Operator's Certificate",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AOG",
    "meaning": "Aircraft On Ground",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AOM",
    "meaning": "Aircraft Operating Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AP",
    "meaning": "Autopilot",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AP/FD",
    "meaning": "Autopilot/Flight Director",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "APC",
    "meaning": "Area Positive Control",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "APLC",
    "meaning": "Aircraft Power Line Conditioner",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "APM",
    "meaning": "Airport Planning Manual",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "APP",
    "meaning": "Approach Control-Approach Control Office",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "APPR",
    "meaning": "Approach",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "APS",
    "meaning": "Auxiliary Power Supply",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "APU",
    "meaning": "Auxiliary Power Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AQP",
    "meaning": "Advanced Qualification Program",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ARC",
    "meaning": "Air Refueling Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ARFF",
    "meaning": "Aircraft Rescue and Firefighting",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ARINC",
    "meaning": "Aeronautical Radio Incorporated",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ARM",
    "meaning": "Airworthiness Review Meeting | Aircraft Recovery Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ARN",
    "meaning": "Aircraft Registration Number",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ARP",
    "meaning":
        "Aerospace Recommended Practice | Aerodrome Reference Point - Airport Reference Point",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ARPT",
    "meaning": "Airport",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ARR",
    "meaning": "Arrival, Arriving",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ARTCC",
    "meaning": "Air Route Traffic Control Center",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ARTS",
    "meaning": "Automated Radar Terminal System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ARU",
    "meaning": "Audio Reproducer Unit | Aircraft Router Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "AS",
    "meaning": "Airspeed | Airscoop",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ASA",
    "meaning": "All Speed Aileron | Audio and Sign Adapter",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ASD",
    "meaning": "Accelerate Stop Distance",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ASDA",
    "meaning": "Accelerate-Stop Distance Available",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ASDE-X",
    "meaning": "Airport Surface Detection Equipment-Model X",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ASI",
    "meaning": "Airspeed Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ASM",
    "meaning": "Aircraft Schematics Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ASOS",
    "meaning": "Automated Surface Observing System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ASPSU",
    "meaning": "Autonomous Standby Power Supply Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ASR",
    "meaning": "Airport Surveillance Radar",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ASSC",
    "meaning": "Airport Surface Surveillance Capability",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AT",
    "meaning": "Autothrottle | Autothrust",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ATA",
    "meaning": "Air Transport Association of America | Actual Time of Arrival",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ATAM",
    "meaning": "Airbus Takeoff Analysis Module",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ATC",
    "meaning": "Air Traffic Control",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ATCRB",
    "meaning": "Air Traffic Control Radar Beacon",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ATCSS",
    "meaning": "Air Traffic Control Data Link Signalling System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ATCT",
    "meaning": "Air Traffic Control Tower",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ATD",
    "meaning": "Actual Time of Departure | Along-Track Distance (RNAV/GPS)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ATI",
    "meaning": "Air Transport Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ATIMS",
    "meaning": "Air Traffic and Information Management System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ATIS",
    "meaning": "Automatic Terminal Information Service",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ATM",
    "meaning": "Air Traffic Management",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ATP",
    "meaning": "Airline Transport Pilot",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ATRCCS",
    "meaning": "Automatic Turbine Rotor Clearance Control System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ATS",
    "meaning": "Air Traffic Service | Autothrottle / Autothrust System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ATSU",
    "meaning": "Air Traffic Service Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ATT",
    "meaning": "Attitude | Attitude Reference",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ATTND",
    "meaning": "Attendant",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ATZ",
    "meaning": "Aerodrome Traffic Zone",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AUTOCAL",
    "meaning": "Autocalibration",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AUTOLAND",
    "meaning": "Automatic Landing",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "AWC",
    "meaning": "Aviation Weather Center",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AWLS",
    "meaning": "All Weather Landing System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AWM",
    "meaning": "Aircraft Wiring Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "AWOS",
    "meaning": "Automated Surface Weather Observing System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AWW",
    "meaning": "Severe Weather Forecast Alert",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AWY",
    "meaning": "Airway",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "AX",
    "meaning": "Longitudinal Acceleration",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "AY",
    "meaning": "Lateral Acceleration",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "AZ",
    "meaning": "Vertical Acceleration | Azimuth",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "AZFW",
    "meaning": "Actual Zero Fuel Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "B/D",
    "meaning": "Bottom of Descent",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "BARC",
    "meaning": "Barometric Altitude Rate Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BARO",
    "meaning": "Barometric",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "BAT",
    "meaning": "Battery (Electrical)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BCF",
    "meaning": "Brake Cooling Fan",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BCL",
    "meaning": "Battery Charge Limiter",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BCN",
    "meaning": "Beacon",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "BCRC",
    "meaning": "Bulk Crew Rest Compartment",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "BCS",
    "meaning": "Brake Control System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BCU",
    "meaning": "Brake Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BER",
    "meaning": "Beyond Economical Repair",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "BEW",
    "meaning": "Basic Empty Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "BFDAS",
    "meaning": "Basic Flight Data Acquisition System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "BHP",
    "meaning": "Brake Horsepower",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "BITE",
    "meaning": "Built-in Test Equipment",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BL",
    "meaning": "Bleed",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BLES",
    "meaning": "Brake Life Extension System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BLG",
    "meaning": "Body Landing Gear",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BLV",
    "meaning": "Bleed Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BMEP",
    "meaning": "Brake Mean Effective Pressure",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "BMI",
    "meaning": "BITE Monitoring Interface",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "BMS",
    "meaning": "Special Weather Bulletin (Bulletin Météo Spécial)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "BOW",
    "meaning": "Basic Operating Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "BPTU",
    "meaning": "Brake Pedal Transmitter Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BRK",
    "meaning": "Brake",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BRKS",
    "meaning": "Brakes",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BSCS",
    "meaning": "Braking and Steering Control System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "BT",
    "meaning": "Bus Tie",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BTA",
    "meaning": "Bogie Trim Actuator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BTC",
    "meaning": "Bus Tie Contactor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BTCM",
    "meaning": "Brake Temperature Compensation Module",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BTMS",
    "meaning": "Brake Temperature Monitoring System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BTMU",
    "meaning": "Brake Temperature Monitoring Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BTR",
    "meaning": "Bus Tie Relay",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BTS",
    "meaning": "Brake Temperature Sensor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BTU",
    "meaning": "British thermal unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "BU",
    "meaning": "Battery Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "BYDU",
    "meaning": "Back-Up Yaw Damper Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "C/B",
    "meaning": "Circuit Breaker",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "C/L",
    "meaning": "Check List",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "C/S",
    "meaning": "Call Sign",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CAA",
    "meaning": "Civil Aviation Authority | Central Aviation Archive",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CAI",
    "meaning": "Combustion Area Inspection",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CALC",
    "meaning": "Cargo Acceptance and Load Control",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "CAMI",
    "meaning": "Civil Aeromedical Institute",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CAOA",
    "meaning": "Corrected Angle Of Attack",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "CAOM",
    "meaning": "Cabin Attendant Operating Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CAPT",
    "meaning": "Captain",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CAS",
    "meaning": "Calibrated Airspeed | Collision Avoidance System",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "CAT",
    "meaning": "Clear Air Turbulence | Approach Category",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CAUT",
    "meaning": "Caution",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CAUT LT",
    "meaning": "Caution Light",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CAVOK",
    "meaning": "Ceiling and Visibility OK",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CBM",
    "meaning": "Circuit Breaker Monitoring",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CBMF",
    "meaning": "Circuit Breaker Monitoring Function",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CBMS",
    "meaning": "Circuit Breaker Monitoring System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CBMU",
    "meaning": "Circuit Breaker Monitoring Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CBT",
    "meaning": "Computer-Based Training",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CC",
    "meaning": "Compass Course",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CCG",
    "meaning": "Cabin Configuration Guide",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CCOM",
    "meaning": "Cabin Crew Operating Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CCQ",
    "meaning": "Cross Crew Qualification",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CCRC",
    "meaning": "Cabin Crew Rest Compartment",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CCRM",
    "meaning": "Cabin Crew Rest Module",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CDB",
    "meaning": "Configuration Database",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CDI",
    "meaning": "Course Deviation Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CDL",
    "meaning": "Configuration Deviation List",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CDLCU",
    "meaning": "Cockpit Door Locking Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CDSU",
    "meaning": "Cockpit Door Surveillance Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CDU",
    "meaning": "Control and Display Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CEET",
    "meaning": "Cabin Emergency Evacuation Trainer",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CF",
    "meaning": "Course to a Fixed Waypoint",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CFI",
    "meaning": "Certified Flight Instructor",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CFIT",
    "meaning": "Controlled Flight Into Terrain",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CFP",
    "meaning": "Computerized Flight Plan",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CFR",
    "meaning": "Code of Federal Regulations",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CFVCU",
    "meaning": "Cargo Fire Verification Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CFVS",
    "meaning": "Cargo Fire Verification System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CG",
    "meaning": "Center of Gravity",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "CGCS",
    "meaning": "Center of Gravity Control System",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "CI",
    "meaning": "Cost Index | Course to an Intercept",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "CIT",
    "meaning": "Power Plant and APU Compressor Inlet Temperature",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CKPT",
    "meaning": "Cockpit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CL",
    "meaning": "Center of Lift | Climb",
    "category": "Airspeeds & Performance"
  },
  {"acronym": "CLB", "meaning": "Climb", "category": "Airspeeds & Performance"},
  {
    "acronym": "CLG",
    "meaning": "Centerline Landing Gear",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CLR ALT",
    "meaning": "Clearance Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CLRNC",
    "meaning": "Clearance",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CLS",
    "meaning": "Cargo Loading System",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "CMD",
    "meaning": "Command",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CMM",
    "meaning": "Component Maintenance Manual | Calibration Memory Module",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CMT",
    "meaning": "Cabin Management Terminal",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CO RTE",
    "meaning": "Company Route",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "COP",
    "meaning": "Changeover Point",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "COPI",
    "meaning": "Copilot",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CoW",
    "meaning": "Certificate of Waiver",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CPC",
    "meaning": "Cabin Pressure Controller",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CPCP",
    "meaning": "Corrosion Prevention and Control program",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CPDLC",
    "meaning": "Controller-Pilot Data Link Communications",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CPMS",
    "meaning": "Cabin and Passenger Management System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CPRSR",
    "meaning": "Compressor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CRC",
    "meaning":
        "Cyclic Redundancy Check | Crew Rest Compartment | Continuous Repetitive Chime",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CRM",
    "meaning": "Crew Resource Management",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CROSSFEEDR",
    "meaning": "Crossfeeder",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CRU",
    "meaning": "Cabin Router Unit",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CRZ",
    "meaning": "Cruise",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CS",
    "meaning": "Control Station",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CSD",
    "meaning": "Constant Speed Drive",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "CSE",
    "meaning": "Course Set Error",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CSF/L",
    "meaning": "Continuous Safe Flight/Landing",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "CSI",
    "meaning": "Cycles Since Installation",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "CSM",
    "meaning": "Computer Software Manual",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CSM/G",
    "meaning": "Constant Speed Motor/Generator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CSS",
    "meaning": "Cockpit System Simulator",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CSTR",
    "meaning": "Constraint",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CSU",
    "meaning": "Command Sensor Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CTA",
    "meaning": "Control Area",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CTAF",
    "meaning": "Common Traffic Advisory Frequency",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CTR",
    "meaning": "Center | Control Zone | Contour",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CVR",
    "meaning": "Cockpit Voice Recorder",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CVRS",
    "meaning": "Cockpit Voice Recorder System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "CWA",
    "meaning": "Center Weather Advisory",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "CWS",
    "meaning": "Control Wheel Steering",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "CWY",
    "meaning": "Clearway",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "D/D",
    "meaning": "Engine Out Drift Down Point",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "DA",
    "meaning": "Decision Altitude | Density Altitude | Drift Angle",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "DABS",
    "meaning": "Discrete Address Beacon System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "DADC",
    "meaning": "Digital Air Data Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DADS",
    "meaning": "Digital Air Data System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DAGS",
    "meaning": "Dry Air Generation System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DAR",
    "meaning": "Designated Airworthiness Representative (FAA)",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DAS/STC",
    "meaning": "Designated Alteration Station / Supplemental Type Certificate",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DCD",
    "meaning": "Data Control and Display",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DCDU",
    "meaning": "Datalink Control and Display Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DCL",
    "meaning": "Digital Cabin Logbook",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DCR",
    "meaning": "Dock on Crew Rest",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DCRC",
    "meaning": "Dock on Crew Rest Compartment",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DDCU",
    "meaning": "Dedicated Display and Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DDP",
    "meaning": "Declaration of Design and Performance",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "DDRMI",
    "meaning": "Digital Distance and Radio Magnetic Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DECEL",
    "meaning": "Decelerate",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DEDP",
    "meaning": "Data Entry and Display Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DEFDARS",
    "meaning":
        "Digital Expandable Flight Data Acquisition and Recording System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DEFUEL",
    "meaning": "Defueling",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DEP",
    "meaning": "Departure",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "DEPRESS",
    "meaning": "Depressurization",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DES",
    "meaning": "Descent",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "DEV",
    "meaning": "Deviation (Magnetic Compass)",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DEW",
    "meaning": "Delivery Empty Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "DF",
    "meaning": "Direction Finder",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DFA",
    "meaning": "Delayed Flaps Approach",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "DFDAMU",
    "meaning": "Digital Flight Data Acquisition and Management Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DFDR",
    "meaning": "Digital Flight Data Recorder",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DH",
    "meaning": "Decision Height",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "DI",
    "meaning": "Deicing",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DLOAD",
    "meaning": "Data Loading",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "DLRB",
    "meaning": "Data Loading Routing Box",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "DLS",
    "meaning": "Data Loading Selector",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "DME",
    "meaning": "Distance Measuring Equipment",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "DOC",
    "meaning": "Declaration of Compliance | Direct Operating Cost",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DOW",
    "meaning": "Dry Operating Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "DP",
    "meaning": "Departure Procedure",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "DPE",
    "meaning": "Designated Pilot Examiner",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DPI",
    "meaning": "Differential Pressure Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DR",
    "meaning": "Dead Reckoning",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "DRMI",
    "meaning": "Distance Radio Magnetic Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DSCS",
    "meaning": "Doors and Escape Slides Control System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DSIP",
    "meaning": "Door/Slide Indication Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DSMCU",
    "meaning": "Doors and Slides Management Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DSMS",
    "meaning": "Doors and Slides Management System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "DSTRK",
    "meaning": "Desired Track",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "DTG",
    "meaning": "Distance to Go",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "DVFR",
    "meaning": "Defense Visual Flight Rules",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "E-LSA",
    "meaning": "Experimental Light-Sport Category Aircraft",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "E/T",
    "meaning": "Electrical Trim",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EAC",
    "meaning": "Expect Approach Clearance",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "EADI",
    "meaning": "Electronic Attitude Director Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EAS",
    "meaning": "Equivalent Airspeed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "EASA",
    "meaning": "European Union Aviation Safety Agency",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EAT",
    "meaning": "Expected Approach Time",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "EBAS",
    "meaning": "Engine Bleed Air System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EBCU",
    "meaning": "Emergency Brake Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EBHA",
    "meaning": "Electrical Backup Hydraulic Actuator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EC",
    "meaning": "Engine Control",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ECAM",
    "meaning": "Electronic Centralized Aircraft Monitoring",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ECM",
    "meaning": "Engine Condition Monitoring | Engineering Coordination Memo",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ECP",
    "meaning": "ECAM Control Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ECS",
    "meaning": "Electronic Cooling System | Environmental Control System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EDB",
    "meaning": "ECAM Data Book",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EDCT",
    "meaning": "Estimated Departure Clearance Time",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "EDP",
    "meaning": "Engine Driven Pump",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EEC",
    "meaning": "Electronic Engine Control / Engine Electronic Controller",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EFB",
    "meaning": "Electronic Flight Bag",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EFC",
    "meaning": "Expect Further Clearance",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "EFCC",
    "meaning": "Electronic Flight Control Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EFCS",
    "meaning": "Electrical Flight Control System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EFCU",
    "meaning": "Electrical Flight Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EFD",
    "meaning": "Electronic Flight Display",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EFDARS",
    "meaning": "Expandable Flight Data Acquisition and Recording Systems",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EFF/FFU",
    "meaning": "Electronic Flight Folder/Flight Follow-Up",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EFIS",
    "meaning": "Electronic Flight Instrument System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EFOB",
    "meaning": "Estimated Fuel on Board",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "EGIU",
    "meaning": "Electrical Generation Interface Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EGPWM",
    "meaning": "Enhanced Ground Proximity Warning Module",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EGPWS",
    "meaning": "Enhanced Ground Proximity Warning System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EGT",
    "meaning": "Exhaust Gas Temperature",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EHA",
    "meaning": "Electro-Hydrostatic Actuator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EHAC",
    "meaning": "Electro-Hydrostatic Actuator Contactor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EHCU",
    "meaning": "Electromechanical Handforce Control Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EHSI",
    "meaning": "Electronic Horizontal Situation Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EICAS",
    "meaning": "Engine Indicating and Crew Alerting System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EIPM",
    "meaning": "Engine Interface Power Management",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EIPMU",
    "meaning": "Engine Interface Power Management Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EIS",
    "meaning": "Electronic Instrument System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EIU",
    "meaning": "Engine Interface Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EIVMU",
    "meaning": "Engine Interface and Vibration Monitoring Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ELAC",
    "meaning": "Elevator Aileron Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ELC",
    "meaning": "Emergency Line Contactor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ELEV",
    "meaning": "Elevator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ELS",
    "meaning": "Emergency Lighting System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ELT",
    "meaning": "Emergency Locator Transmitter",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EM",
    "meaning": "Engine Manual",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EMER",
    "meaning": "Emergency",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EMU",
    "meaning": "Engine Maintenance Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "END",
    "meaning": "Endurance",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ENG",
    "meaning": "Engine",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ENG OUT",
    "meaning": "Engine Out",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ENP",
    "meaning": "Estimated Normal Payload",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "EO",
    "meaning": "Engine Out",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "EOSID",
    "meaning": "Engine Out Standard Instrument Departure",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "EPGS",
    "meaning": "Electrical Power Generation System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EPR",
    "meaning": "Engine Pressure Ratio",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EPR.D",
    "meaning": "EPR Descent",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "EPR.L",
    "meaning": "EPR Latch",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EPSU",
    "meaning": "Emergency Power Supply Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EPU",
    "meaning": "Emergency Power Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ER",
    "meaning": "Extended Range",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ERMM",
    "meaning": "En Route Moving Map",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ERU",
    "meaning": "Engine Relay Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ESB",
    "meaning": "Evaluation Service Bulletin",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ESD",
    "meaning": "ElectroStatic Discharge",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ESHP",
    "meaning": "Equivalent Shaft Horsepower",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ESLB",
    "meaning": "ECAM System Logic Book",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ESLD",
    "meaning": "ECAM System Logic Data",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ESP",
    "meaning": "Electrical Standard Practices",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ESPM",
    "meaning": "Electrical Standard Practices Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ETA",
    "meaning": "Estimated Time of Arrival",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ETACS",
    "meaning": "External and Taxiing Aid Camera System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ETD",
    "meaning": "Estimated Time of Departure",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ETE",
    "meaning": "Estimated Time En Route",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ETOPS",
    "meaning": "Extended-Range Twin-Engine Operations",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ETP",
    "meaning": "Equal Time Point",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ETRAC",
    "meaning": "Electronic Thrust Reverser Actuation Controller",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ETRAS",
    "meaning": "Electrical Thrust Reverser Actuation System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ETT",
    "meaning": "Estimated Time for Takeoff",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "EVAC",
    "meaning": "Evacuation",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "EVMU",
    "meaning": "Engine Vibration Monitoring Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "EWCG",
    "meaning": "Empty Weight Center of Gravity",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "EWD",
    "meaning": "Engine/Warning Display",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "F-G/S",
    "meaning": "FLS Glide Slope",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "F-LOC",
    "meaning": "FLS Localizer",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "F-PLN",
    "meaning": "Flight Plan",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "F/CTL",
    "meaning": "Flight Controls",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "F/E",
    "meaning": "Flight Engineer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "F/O",
    "meaning": "First Officer",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FA",
    "meaning":
        "Area Forecast | Course from a Fixed Waypoint to an Altitude Termination",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FAA",
    "meaning": "Federal Aviation Administration",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FAC",
    "meaning": "Flight Augmentation Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FADEC",
    "meaning": "Full Authority Digital Engine Control",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FAF",
    "meaning": "Final Approach Fix",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FANS",
    "meaning": "Future Air Navigation System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FAOM",
    "meaning": "Flight Attendant Operating Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FAP",
    "meaning": "Final Approach Point | Forward Attendant Panel",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FAR",
    "meaning": "Federal Aviation Regulations",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FAROS",
    "meaning": "Final Approach Runway Occupancy Signal",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FAWP",
    "meaning": "Final Approach Waypoint",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FB",
    "meaning": "Winds and Temperatures Aloft Forecast",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FBS",
    "meaning": "Fixed Base Simulator",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FBW",
    "meaning": "Fly-By-Wire",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FC",
    "meaning": "Course from a Fixed Waypoint to a Changeover Point",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FCC",
    "meaning": "Flight Control Computer | Federal Communications Commission",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FCCS",
    "meaning": "Flight Control Computer System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FCCU",
    "meaning": "Flight Control Computer Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FCDC",
    "meaning": "Flight Control Data Concentrator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FCGU",
    "meaning": "Flight Control and Guidance Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FCMC",
    "meaning": "Fuel Control and Monitoring Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FCMS",
    "meaning": "Fuel Control Monitoring System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FCOM",
    "meaning": "Flight Crew Operating Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FCPC",
    "meaning": "Flight Control Primary Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FCPI",
    "meaning": "Flight Control Position Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FCR",
    "meaning": "Flight Crew Report",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FCRC",
    "meaning": "Flight Crew Rest Compartment",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FCSC",
    "meaning": "Flight Control Secondary Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FCTM",
    "meaning": "Flight Crew Training Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FCU",
    "meaning": "Flight Control Unit | Fuel Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FD",
    "meaning":
        "Flight Director | Fuselage Datum | Course from a Fixed Waypoint to a DME Distance",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FDAU",
    "meaning": "Flight Data Acquisition Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FDC",
    "meaning": "Flight Data Center",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FDCE",
    "meaning": "Flight Deck and Cabin Effects",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FDE",
    "meaning": "Flight Deck Effect",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FDIMU",
    "meaning": "Flight Data Interface and Management Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FDP",
    "meaning": "Flight Duty Period",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FDR",
    "meaning": "Flight Data Recorder",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FDU",
    "meaning": "Fire Detection Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FES",
    "meaning": "Fire Extinguishing System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FEW",
    "meaning": "Fleet Empty Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "FF",
    "meaning": "Fuel Flow | Ferry Flight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "FFCC",
    "meaning":
        "Forward Facing Crew Cockpit Configuration | Forward Facing Crew Cockpit Concept",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FFCCV",
    "meaning":
        "Forward Flange Compressor Casing Vibration | Fan Frame Compressor Case Vertical",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FFS",
    "meaning": "Full Flight Simulator",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FGE",
    "meaning": "Flight Guidance and Envelope",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FGES",
    "meaning": "Flight Guidance and Envelope System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FHA",
    "meaning": "Functional Hazard Analysis",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FIDS",
    "meaning": "Fault Isolation and Detection System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FIM",
    "meaning": "Fault Isolation Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FIR",
    "meaning": "Flight Information Region",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FIS",
    "meaning": "Flight Information Services",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FIS-B",
    "meaning": "Flight Information Services-Broadcast",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FL",
    "meaning": "Flight Level",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FLC",
    "meaning": "Feel and Limitation Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FLDK",
    "meaning": "Flight Deck",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FLEX",
    "meaning": "Flexible",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "FLIP",
    "meaning": "Flight Information Publication (Department of Defense)",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {"acronym": "FLP", "meaning": "Flap", "category": "Airspeeds & Performance"},
  {
    "acronym": "FLS",
    "meaning": "FMS Landing System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FLSCU",
    "meaning": "Fuel Level Sensing Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FLXTO",
    "meaning": "Flexible Take-Off",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "FM",
    "meaning": "Flight Management | Fan Marker",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FMA",
    "meaning": "Flight Mode Annunciator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FMC",
    "meaning": "Flight Management Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FMCS",
    "meaning": "Flight Management Computer System (FMC and CDU)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FMES",
    "meaning": "Failure Mode and Effects Summary",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FMGC",
    "meaning": "Flight Management and Guidance Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FMGEC",
    "meaning": "Flight Management Guidance and Envelope Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FMGES",
    "meaning": "Flight Management Guidance and Envelope System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FMGS",
    "meaning": "Flight Management and Guidance System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FMS",
    "meaning": "Flight Management System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FMU",
    "meaning": "Fuel Metering Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FMV",
    "meaning": "Fuel Metering Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FNA",
    "meaning": "Final Approach",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FNCP",
    "meaning": "Flight Navigation Control Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FNSG",
    "meaning": "Flight Navigation Symbol Generator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FOB",
    "meaning": "Fuel On Board",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "FOC",
    "meaning": "Fuel/Oil Cooler",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FOCT",
    "meaning": "Flight Operations Consultation Tool",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FOD",
    "meaning": "Foreign Object Damage | Fuel Over Destination",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FOM",
    "meaning": "Flight Operations Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FOQA",
    "meaning": "Flight Operations Quality Assurance",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FOS",
    "meaning": "Fuel Operator Station",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FPA",
    "meaning": "Flight Path Angle",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "FPD",
    "meaning": "Freezing Point Depressant",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FPEEPMS",
    "meaning": "Floor Proximity Emergency Escape Path Marking System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FPL",
    "meaning": "Flight Plan",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FPM",
    "meaning": "Feet per Minute",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "FPMU",
    "meaning": "Fuel Properties Measurement Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FPS",
    "meaning": "Fire Protection System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FPV",
    "meaning": "Flight Path Vector",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "FQ",
    "meaning": "Fuel Quantity",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FQDC",
    "meaning": "Fuel Quantity Data Concentrator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FQI",
    "meaning": "Fuel Quantity Indicating / Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FQIC",
    "meaning": "Fuel Quantity Indication Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FQMS",
    "meaning": "Fuel Quantity and Management System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FRM",
    "meaning": "Fault Reporting Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FRV",
    "meaning": "Fuel Return Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FSB",
    "meaning": "Fasten Seat Belts",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FSDO",
    "meaning": "Flight Standards District Office",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FSS",
    "meaning": "Flight Service Station",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "FST",
    "meaning": "Fire/Smoke/Toxicity",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FTD",
    "meaning": "Flight Training Device",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "FTE",
    "meaning": "Flight Test Engineer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FTI",
    "meaning": "Flight Test Installation",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "FTIS",
    "meaning": "Fuel Tank Inerting System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FTK",
    "meaning": "Fuel Tank",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FTSP",
    "meaning": "Floor Temperature Setting Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FU",
    "meaning": "Fuel Used",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FW",
    "meaning": "Firewall",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FWC",
    "meaning": "Flight Warning Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FWS",
    "meaning": "Flight Warning System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "FWSD",
    "meaning": "Flight Warning and System Display",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "G/A",
    "meaning": "Ground-to-Air",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "G/G",
    "meaning": "Ground Guidance",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "G/S",
    "meaning": "Glide Slope",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GA",
    "meaning": "Go-Around | General Aviation",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "GAA",
    "meaning": "Glide Angle in Air",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "GAG",
    "meaning": "Glide Angle over Ground",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "GAHMM",
    "meaning": "Global Aircraft Health Monitoring and Management",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GAPCU",
    "meaning": "Ground and Auxiliary Power Control Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GBAS",
    "meaning": "Ground-Based Augmentation System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GCA",
    "meaning": "Ground-Controlled Approach System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GCR",
    "meaning": "Generator Control Relay",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GCU",
    "meaning": "Generator Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GEN",
    "meaning": "Generator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GES",
    "meaning": "Ground Earth Station",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GFA",
    "meaning": "Graphical Forecasts for Aviation",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GFI",
    "meaning": "Ground Fault Interruption",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GGPCU",
    "meaning": "Generator and Ground Power Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GLC",
    "meaning": "Generator Line Contactor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GLR",
    "meaning": "Generator Line Relay",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GLS",
    "meaning": "GNSS Landing System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GLT",
    "meaning": "Ground Leak Test",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GMR",
    "meaning": "Ground Movement Radar",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GMT",
    "meaning": "Greenwich Mean Time",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GND",
    "meaning": "Ground",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GNLU",
    "meaning": "GNSS Navigation and Landing Unit",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GNSS",
    "meaning": "Global Navigation Satellite System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GP",
    "meaning": "Glide Path",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GPCU",
    "meaning": "Ground Power Control Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GPH",
    "meaning": "Gallons per Hour",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "GPS",
    "meaning": "Global Positioning System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GPU",
    "meaning": "Ground Power Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GPWC",
    "meaning": "Ground Proximity Warning Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GPWS",
    "meaning": "Ground Proximity Warning System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GRP",
    "meaning": "Ground/Geographical Reference Point | Ground Reference Point",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GRU",
    "meaning": "Ground Refrigeration Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GS",
    "meaning": "Glide Slope | Ground Speed",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GSB",
    "meaning": "Ground Service Bus",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GSE",
    "meaning": "Ground Support Equipment",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GSHLD",
    "meaning": "Glareshield",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GSM",
    "meaning": "General Structure Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "GSP",
    "meaning": "Ground Service Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "GTG-2",
    "meaning": "Graphical Turbulence Guidance",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "GW",
    "meaning": "Gross Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "H NAV",
    "meaning": "Horizontal Navigation",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HA",
    "meaning": "Holding Pattern to an Altitude Termination",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HADC",
    "meaning": "Hybrid Air Data Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HAS",
    "meaning": "Heading and Attitude System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HAT",
    "meaning": "Height Above Touchdown",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HCU",
    "meaning": "Hydraulic Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HDG",
    "meaning": "Heading",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HDG/S",
    "meaning": "Heading Selected",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HDWHL",
    "meaning": "Handwheel",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "HEGS",
    "meaning": "Hydraulic Electrical Generating System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HF",
    "meaning": "High Frequency | Holding Pattern to a Fixed Waypoint",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HFDR",
    "meaning": "High Frequency Data Radio",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HIRL",
    "meaning": "High Intensity Runway Lights",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HM",
    "meaning": "Holding Pattern with a Manual Termination",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HMI",
    "meaning": "Human-Machine Interface",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "HOLD",
    "meaning": "Holding",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HOT",
    "meaning": "High Oil Temperature",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HP",
    "meaning": "Horsepower",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "HPC",
    "meaning":
        "Rear Compressor Rotor and Stator Assembly | High Pressure Compressor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HPT",
    "meaning":
        "High Pressure Turbine | Rear Compressor Drive Turbine Rotor Assembly",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HPTACC",
    "meaning": "High Pressure Turbine Active Clearance Control",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HPTC",
    "meaning": "High Pressure Turbine Clearance",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HPTCC",
    "meaning":
        "High Pressure Turbine Case Cooling | High Pressure Turbine Clearance Control",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HPTR",
    "meaning": "High Pressure Turbine Rotor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HPV",
    "meaning": "HP Bleed Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HS",
    "meaning": "Hot Spot (Runway)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HSI",
    "meaning": "Horizontal Situation Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HSMU",
    "meaning": "Hydraulic System Monitoring Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HUD",
    "meaning": "Head Up Display",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "HVDF",
    "meaning": "High and Very High Frequency Direction - Finding Station",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "HYD",
    "meaning": "Hydraulic",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "I/I",
    "meaning": "Inspection/Interval",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IA",
    "meaning": "Inspection Authorization",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IAE",
    "meaning": "International Aero Engines",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "IAF",
    "meaning": "Initial Approach Fix",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "IAP",
    "meaning": "Instrument Approach Procedure",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "IAS",
    "meaning": "Indicated Airspeed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "IATA",
    "meaning": "International Air Transport Association",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IAWP",
    "meaning": "Initial Approach Waypoint",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "IBN",
    "meaning": "Identification Beacon",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ICAO",
    "meaning": "International Civil Aviation Organization",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ICCAIA",
    "meaning":
        "International Coordinating Council of Aerospace Industries Associations",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "ICP",
    "meaning": "Integrated Control Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "IDG",
    "meaning": "Integrated Drive Generator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "IF",
    "meaning": "Intermediate Fix | Initial Fix",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "IFA",
    "meaning":
        "International Federation of Airworthiness | Integrated Final Assembly",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IFR",
    "meaning": "Instrument Flight Rules",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "IFSD",
    "meaning": "In-Flight Shut Down",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IGGS",
    "meaning": "Inert Gas Generation System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IGN",
    "meaning": "Ignition",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ILS",
    "meaning": "Instrument Landing System (LOC and G/S)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "IM",
    "meaning": "Inner Marker (ILS)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "IMA",
    "meaning": "Integrated Modular Avionics",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "IMC",
    "meaning": "Instrument Meteorological Conditions",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "INA",
    "meaning": "Initial Approach",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "INB",
    "meaning": "Inbound",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "INOP",
    "meaning": "Inoperative",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "INS",
    "meaning": "Inertial Navigation System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "INST",
    "meaning": "Instrument | Instinctive",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "INTPH",
    "meaning": "Interphone",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "INU",
    "meaning": "Inertial Navigation Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "INV",
    "meaning": "Inverter",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "INWP",
    "meaning": "Intermediate Waypoint",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "IOE",
    "meaning": "Initial Operating Experience",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IOR",
    "meaning": "Immediate Operational Requirement",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IPPU",
    "meaning": "Instrumentation Position Pick-off Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IPRAM",
    "meaning": "Integrated Prerecorded Announcement Module",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IPV",
    "meaning": "Indicator Para Visual",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "IR",
    "meaning": "Instrument Route (MTR) | IFR Military Training Route",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "IRAN",
    "meaning": "Inspection and Repair As Necessary",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IRDC",
    "meaning": "Interface Remote Data Concentrator",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "IRP",
    "meaning": "Integrated Refuel Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "IRS",
    "meaning": "Inertial Reference System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "IRU",
    "meaning": "Inertial Reference Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ISA",
    "meaning": "International Standard Atmosphere",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ISDU",
    "meaning": "Inertial Sensor Display Unit (IRS)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ISG",
    "meaning": "Instrument Symbol Generator Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ISIS",
    "meaning": "Integrated Standby Instrument System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ISP",
    "meaning": "Integrated Static Probe",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "JFGW",
    "meaning": "Jettison Final Gross Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "KCAS",
    "meaning": "Knots Calibrated Airspeed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "KCCU",
    "meaning": "Keyboard and Cursor Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "KIAS",
    "meaning": "Knots Indicated Airspeed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "KT",
    "meaning": "Knot(s)",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "L/D",
    "meaning": "Lift-to-Drag Ratio",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "L/G",
    "meaning": "Landing Gear",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "L/HIRF",
    "meaning": "Lightning/High Intensity Radiated Fields",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LAA",
    "meaning": "Local Airport Advisory",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LAHSO",
    "meaning": "Land and Hold Short Operation",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LAND",
    "meaning": "Landing",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "LCDT",
    "meaning": "Load Compressor Discharge Temperature",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LCIT",
    "meaning": "Load Compressor Inlet Temperature",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LDA",
    "meaning": "Landing Distance Available | Localizer-Type Directional Aid",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "LDG",
    "meaning": "Landing",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "LDI",
    "meaning": "Landing Direction Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LE",
    "meaning": "Leading Edge",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LEHGS",
    "meaning": "Local Electro-Hydraulic Generation System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LEMAC",
    "meaning": "Leading Edge of Mean Aerodynamic Chord",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "LER",
    "meaning": "Leading Edge Rib",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LFR",
    "meaning": "Low Frequency Radio Range",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LGCIS",
    "meaning": "Landing Gear Control Indication System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LGCIU",
    "meaning": "Landing Gear Control and Interface Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LGERS",
    "meaning": "Landing Gear Extension and Retraction System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LGMS",
    "meaning": "Landing Gear Management System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LGWSS",
    "meaning": "Landing Gear Well Surveillance System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LH",
    "meaning": "Left Hand",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LIRL",
    "meaning": "Low Intensity Runway Lights",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LIS",
    "meaning": "Localizer Inertial Smoothing",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LL",
    "meaning": "Latitude/longitude",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LL1",
    "meaning": "Waypoint from Waypoint List Abbreviated",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LLWAS",
    "meaning": "Low-Level Wind Shear Alert System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LMM",
    "meaning": "Compass Locator at Middle Marker (ILS)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LNAV",
    "meaning": "Lateral Navigation",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LOA",
    "meaning": "Letter of Agreement",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LOC",
    "meaning": "Localizer (ILS)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LOM",
    "meaning": "Compass Locator at Outer Marker (ILS)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LORAN",
    "meaning": "Long Range Aid to Air Navigation",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LOSA",
    "meaning": "Line Operations Safety Audit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LPC",
    "meaning":
        "Low Pressure Compressor | Low Compressor Rotor and Stator Assembly | Less Paper in the Cockpit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LPO",
    "meaning": "Landings per Overhaul",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "LPT",
    "meaning":
        "Low Pressure Turbine | Front Compressor Drive Turbine Rotor Assembly",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LPTACC",
    "meaning": "Low Pressure Turbine Active Clearance Control",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LPTC",
    "meaning": "Low Pressure Turbine Clearance",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LPTCC",
    "meaning":
        "Low Pressure Turbine Case Cooling | Low Pressure Turbine Clearance Control",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LPTR",
    "meaning": "Low Pressure Turbine Rotor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LPV",
    "meaning": "Localizer Performance with Vertical Guidance",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LROPS",
    "meaning": "Long Range Operations",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "LRRA",
    "meaning": "Low Range Radio Altimeter",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LRU",
    "meaning": "Line Replaceable Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LS",
    "meaning": "Landing System",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "LSA",
    "meaning": "Light-Sport Category Aircraft | Low Speed Aileron",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LTA",
    "meaning": "Lighter Than Air",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LTE",
    "meaning": "Loss of Tail Rotor Effectiveness",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "LTG",
    "meaning": "Lighting",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "LTO",
    "meaning": "Landing and Takeoff",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "LTS",
    "meaning": "Lights | Load and Trim Sheet Software",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "LW",
    "meaning": "Landing Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MAA",
    "meaning": "Maximum Authorized IFR Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MABH",
    "meaning": "Minimum Approach Breakoff Height",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MAC",
    "meaning": "Mean Aerodynamic Chord",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MALS",
    "meaning": "Medium Intensity Approach Light System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MALSR",
    "meaning":
        "Medium Intensity Approach Lighting System with Runway Alignment Indicator Lights",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MAN",
    "meaning": "Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MAP",
    "meaning": "Missed Approach Point | Manifold Pressure",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MASI",
    "meaning": "Mach Airspeed Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MAWP",
    "meaning": "Missed Approach Waypoint",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MAX CLB",
    "meaning": "Maximum Climb",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MAX DES",
    "meaning": "Maximum Descent",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MCA",
    "meaning": "Minimum Crossing Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MCC",
    "meaning": "Multi-Crew Cooperation",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MCDU",
    "meaning": "Multipurpose Control & Display Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MCL",
    "meaning": "Maximum Climb",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MCP",
    "meaning": "Mode Control Panel (Boeing)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MCPU",
    "meaning": "Motor Control and Protection Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MCT",
    "meaning": "Maximum Continuous Thrust",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MDA",
    "meaning": "Minimum Descent Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MDF",
    "meaning": "Medium Frequency Direction Finding Station",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MDH",
    "meaning": "Minimum Descent Height",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MDU",
    "meaning": "Manual Drive Unit",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MEA",
    "meaning": "Minimum Enroute IFR Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MEC",
    "meaning": "Main Engine Control",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MEF",
    "meaning": "Maximum Elevation Figure",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MEL",
    "meaning": "Minimum Equipment List",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MES",
    "meaning": "Main Engine Start",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MET",
    "meaning": "Meteorological",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "METAR",
    "meaning": "Aerodrome Routine Meteorological Report",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MEW",
    "meaning": "Manufacturer's Empty Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MFD",
    "meaning": "Multi-Function Display",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MFTW",
    "meaning": "Maximum Design Fuel Transfer Weight",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MGT",
    "meaning": "Measured Gas Temperature",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MH",
    "meaning": "Magnetic Heading",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MHA",
    "meaning": "Minimum Holding Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MHSU",
    "meaning": "Magnetic Heading Sensor Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MIN FUEL",
    "meaning": "Minimum Fuel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MIP",
    "meaning": "Master Interphone Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MIRL",
    "meaning": "Medium Intensity Runway Lights",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MKR",
    "meaning": "Marker (radio) Beacon",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MLG",
    "meaning": "Main Landing Gear",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MLI",
    "meaning": "Magnetic Level Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MLIH",
    "meaning": "Magnetic Level Indicator Housing",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MLS",
    "meaning": "Microwave Landing System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MLW",
    "meaning": "Maximum Design Landing Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MM",
    "meaning": "Middle Marker (ILS)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MMEL",
    "meaning": "Master Minimum Equipment List",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MMI",
    "meaning": "Manual Magnetic Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MMO",
    "meaning": "Maximum Operating Mach Number",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MMR",
    "meaning": "Multi-Mode Receiver",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "Mn",
    "meaning": "Mach Number",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MNPS",
    "meaning": "Minimum Navigation Performance Specification",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MOA",
    "meaning": "Military Operations Area",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MOC",
    "meaning": "Means of Compliance",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MOCA",
    "meaning": "Minimum Obstruction Clearance Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MON",
    "meaning": "Minimum Operational Network (VOR)",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MORA",
    "meaning": "Minimum Off Route Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MOU",
    "meaning": "Memorandum of Understanding",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MRA",
    "meaning": "Minimum Reception Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MRW",
    "meaning": "Maximum Ramp Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MSA",
    "meaning": "Minimum Safe / Sector Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MSL",
    "meaning": "Mean Sea Level",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MSU",
    "meaning": "Mode Selector Unit (IRS)",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MTI",
    "meaning": "Multi Tank Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MTO",
    "meaning": "Maximum Take-Off",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "MTOGW",
    "meaning": "Maximum Takeoff Gross Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MTOW",
    "meaning": "Maximum Takeoff Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MTP",
    "meaning": "Maintenance and Test Panel (AFS)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MTR",
    "meaning": "Military Training Route",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MTW",
    "meaning": "Maximum Design Taxi Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MTXW",
    "meaning": "Maximum Taxi Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MVA",
    "meaning": "Minimum Vectoring Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MVFR",
    "meaning": "Marginal Visual Flight Rules",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "MWARN",
    "meaning": "Master Warning",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MWC",
    "meaning": "Master Warning Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MWP",
    "meaning": "Master Warning Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MWS",
    "meaning": "Master Warning System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "MZFCG",
    "meaning": "Maximum Zero Fuel Center of Gravity",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "MZFW",
    "meaning": "Maximum Zero Fuel Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "N.O.R",
    "meaning": "Normal Operating Range",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "N/WS",
    "meaning": "Nose Wheel Steering",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "N1",
    "meaning": "Low Pressure Rotor Speed (Engine Fan Speed)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "N1.D",
    "meaning": "N1 Descent",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "N2",
    "meaning": "High Pressure Rotor Speed",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "NADP",
    "meaning": "Noise Abatement Departure Procedure",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "NAI",
    "meaning": "Nacelle Anti-Icing",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "NAS",
    "meaning": "National Airspace System | Navy and Army Standard",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "NASA",
    "meaning": "National Aeronautics and Space Administration",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "NAV",
    "meaning": "Navigation",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "NAVAID",
    "meaning": "Navigational Aid",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "NBCM",
    "meaning": "Normal Brake Control Manifold",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "NBSELV",
    "meaning": "Normal Brake Selector Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "NCU",
    "meaning": "Navigation Computer Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ND",
    "meaning": "Navigation Display | Navigation Database",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "NDB",
    "meaning": "Non-Directional Beacon | Navigation Database",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "NFDC",
    "meaning": "National Flight Data Center",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "NLG",
    "meaning": "Nose Landing Gear",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "NM",
    "meaning": "Nautical Mile",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "NMAC",
    "meaning": "Near Midair Collision",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "NMACS",
    "meaning": "FAA Near Midair Collision System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "NonflaG",
    "meaning": "Non-Flammable Compressor Gas",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "NOPT",
    "meaning": "No Procedure Turn Required",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "NOTAM",
    "meaning": "Notice to Airmen (Notice to Air Missions)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "NRP",
    "meaning": "Navigation Reference Point",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "NSIU",
    "meaning": "Nose Static Interface Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "NTSB",
    "meaning": "National Transportation Safety Board",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "NTW",
    "meaning": "Net Total Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "NW",
    "meaning": "Nose Wheel",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "O2",
    "meaning": "Oxygen (Symbol)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "OAT",
    "meaning": "Outside Air Temperature",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "OBOGS",
    "meaning": "On Board Oxygen Generation System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "OBS",
    "meaning": "Omni Bearing Selector",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "OC",
    "meaning": "On Condition | Oceanic Clearance",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "OCL",
    "meaning": "Obstacle Clearance Limit",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "OCM",
    "meaning": "Outflow valve Control Module",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "OCS",
    "meaning": "Obstacle Clearance Surface",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "OCSM",
    "meaning": "Outflow valve Control and Sensor Module",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ODP",
    "meaning": "Obstacle Departure Procedure",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "OEB",
    "meaning": "Operating Engineering Bulletin",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "OFV",
    "meaning": "Outflow Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "OHP",
    "meaning": "Overhead Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "OIS",
    "meaning": "Obstacle Identification Surface",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "OIT",
    "meaning":
        "Oil Inlet Temperature | Operator Information Telex | Onboard Information Terminal",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "OLMS",
    "meaning": "Operational Loads Monitoring System",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "OLW",
    "meaning": "Operational Landing Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "OM",
    "meaning": "Outer Marker (ILS)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ONS",
    "meaning": "Omega Navigation System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "OOT",
    "meaning": "Oil Outlet Temperature",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "OPS",
    "meaning": "Operations",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "OPTS",
    "meaning": "Oleo Pressure and Temperature Sensor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "OROCA",
    "meaning": "Off-Route Obstruction Clearance Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "OSCU",
    "meaning": "Oxygen System Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "OSG",
    "meaning": "Overspeed Safety Governor",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "OTOW",
    "meaning": "Operational Take-Off Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "OUTB",
    "meaning": "Outbound",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "OWE",
    "meaning": "Operating Weight Empty",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "OXY",
    "meaning": "Oxygen",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "P.ALT",
    "meaning": "Profile Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "P.CLB",
    "meaning": "Profile Climb",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "P.DES",
    "meaning": "Profile Descent",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "P.EPR",
    "meaning": "Profile EPR",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "P.MACH",
    "meaning": "Profile Mach",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "P/L",
    "meaning": "Payload",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "PA",
    "meaning": "Pressure Altitude | Passenger Address",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "PADS",
    "meaning": "Pneumatic Air Distribution System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PAPI",
    "meaning": "Precision Approach Path Indicator",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "PAR",
    "meaning": "Precision Approach Radar",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PAS",
    "meaning": "Pitch Attitude Sensor",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PATWAS",
    "meaning": "Pilots' Automatic Telephone Weather Answering Service",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "PAX",
    "meaning": "Passenger",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PBE",
    "meaning": "Protective Breathing Equipment",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PBSELV",
    "meaning": "Park Brake Selector Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PCA",
    "meaning": "Positive Control Airspace",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "PCN",
    "meaning": "Pavement Classification Number",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "PCT",
    "meaning": "Probe Compensator Temperature",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PDSC",
    "meaning": "Pre-Departure Service Check",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PED",
    "meaning": "Pedestal",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PF",
    "meaning": "Pilot Flying",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PFD",
    "meaning": "Primary Flight Display",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PFR",
    "meaning": "Post Flight Report",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PFTU",
    "meaning": "Pedal Feel and Trim Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PHC",
    "meaning": "Probe Heat Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PI",
    "meaning": "Procedure Turn to an Intercept",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PIC",
    "meaning": "Pilot-in-Command",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PIR",
    "meaning": "Precision Instrument Runway",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "PIREP",
    "meaning": "Pilot Report",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "PLT",
    "meaning": "Pilot",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PM",
    "meaning": "Pilot Monitoring",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PMG",
    "meaning": "Permanent Magnet Generator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PNEU",
    "meaning": "Pneumatic",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PNF",
    "meaning": "Pilot Non Flying",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "POB",
    "meaning": "Pressure-Off Brake",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "POH",
    "meaning": "Pilot's Operating Handbook",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "POXIP",
    "meaning": "Passenger Oxygen Indication Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PPH",
    "meaning": "Pounds per Hour",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "PPI",
    "meaning": "Plan Position Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PPOS",
    "meaning": "Present Position",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PR",
    "meaning": "Regulated Pressure (downstream of bleed valve)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PRF",
    "meaning": "Interrogation Rate",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PRM",
    "meaning": "Precision Runway Monitor",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "PROC",
    "meaning": "Procedure",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PROC T",
    "meaning": "Procedure Turn",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PSI",
    "meaning": "Pounds per Square Inch",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PSIA",
    "meaning": "Pounds per Square Inch Absolute",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PSIG",
    "meaning": "Pounds per Square Inch Gage",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PT",
    "meaning": "Procedure Turn | Point",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "PTS",
    "meaning": "Practical Test Standards",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PTT",
    "meaning": "Push-to-Talk | Push-to-Test",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PTU",
    "meaning": "Power Transfer Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "PW",
    "meaning": "Pratt & Whitney",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "PWS",
    "meaning": "Predictive Windshear",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "QAR",
    "meaning": "Quick Access Recorder",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "QDR",
    "meaning": "Magnetic Heading to a Station",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "QFE",
    "meaning":
        "Atmospheric pressure at aerodrome elevation (or runway threshold)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "QNH",
    "meaning":
        "Altimeter sub-scale setting to obtain elevation when on the ground",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "QRH",
    "meaning": "Quick Reference Handbook",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "QTE",
    "meaning": "True Heading to a Station",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "QUJ",
    "meaning": "True Radial from a Station",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "R/C",
    "meaning": "Rate of Climb",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "R/D",
    "meaning": "Rate of Descent",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "R/H",
    "meaning": "Radar Height",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "R/I",
    "meaning": "Radio/Inertial | Removal/Installation",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "R/T",
    "meaning": "Radio Transmit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RA",
    "meaning": "Resolution Advisory | Radio Altimeter / Radio Altitude",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RAAS",
    "meaning": "Runway Awareness and Advisory System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RAC",
    "meaning": "Rules of the Air and Air Traffic Control",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RACC",
    "meaning": "Rotor Active Clearance Control",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RACON",
    "meaning": "Radar Beacon",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RACSB",
    "meaning": "Rotor Active Clearance Start Bleed",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RAD",
    "meaning": "Radio | Random Access Device",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RADCON",
    "meaning": "Radar Data Converter",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RAFC",
    "meaning": "Regional Area Forecast Center",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RAIL",
    "meaning": "Runway Alignment Indicator Light System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RAIM",
    "meaning": "Receiver Autonomous Integrity Monitoring",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RAPCON",
    "meaning": "Radar Approach Control",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RAT",
    "meaning": "Ram Air Turbine | Ram Air Temperature",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RATC",
    "meaning": "Remote Air Traffic Control",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RBN",
    "meaning": "Radio Beacon",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RCAM",
    "meaning": "Runway Condition Assessment Matrix",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RCCB",
    "meaning": "Remote Control Circuit Breaker",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RCL",
    "meaning": "Recall",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "RCLM",
    "meaning": "Runway Center Line Marking",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RCLS",
    "meaning": "Runway Centerline Lighting System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RCO",
    "meaning": "Remote Communication Outlet",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "RDC",
    "meaning": "Remote Data Concentrator",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "RDDMI",
    "meaning": "Radio Dual Distance Magnetic Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "REFUEL",
    "meaning": "Refueling",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "REIL",
    "meaning": "Runway End Identifier Lights",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "REL",
    "meaning": "Runway Entrance Lights",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RF",
    "meaning": "Radio Frequency",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RFFS",
    "meaning": "Rescue and Firefighting Services",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "RH",
    "meaning": "Right Hand",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "RIL",
    "meaning": "Runway Intersection Lights",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RLA",
    "meaning": "Reverser Lever Angle",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RM",
    "meaning": "Radio Magnetic",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RMI",
    "meaning": "Radio Magnetic Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RMP",
    "meaning": "Radio Management Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RMU",
    "meaning": "Radio Management Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RNAV",
    "meaning": "Area Navigation",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RNI",
    "meaning": "Radio Navigation Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RNP",
    "meaning": "Required Navigation Performance",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ROC",
    "meaning": "Regional Operations Center (FAA)",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "RPM",
    "meaning": "Revolutions per Minute",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "RR",
    "meaning": "Low or Medium Range Frequency Radio Range Station | Rudder Rib",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RSP",
    "meaning": "Responder Beacon",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RSR",
    "meaning": "Route Surveillance Radar",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RTCA",
    "meaning": "Radio Technical Commission for Aeronautics",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RTE",
    "meaning": "Route",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RTG",
    "meaning": "Rating",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "RTL",
    "meaning": "Rudder Travel Limiting",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RTLU",
    "meaning": "Rudder Travel Limiting Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RTO",
    "meaning": "Rejected Takeoff",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "RTOLW",
    "meaning": "Runway Takeoff and Landing Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "RTOW",
    "meaning": "Runway Takeoff Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "RTU",
    "meaning": "Rate of Turn Unit | Radar Transceiver Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RUD",
    "meaning": "Rudder",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "RVR",
    "meaning": "Runway Visual Range",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RVSM",
    "meaning": "Reduced Vertical Separation Minimum",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RWY",
    "meaning": "Runway",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "RwyCC",
    "meaning": "Runway Condition Code",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "S-LSA",
    "meaning": "Special Light-Sport Category Aircraft",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SAA",
    "meaning": "Special Activity Airspace",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SALS",
    "meaning": "Short Approach Light System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SAR",
    "meaning": "Smart Access Recorder",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SAT",
    "meaning": "Static Air Temperature",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SATCOM",
    "meaning": "Satellite Communication",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SB",
    "meaning": "Service Bulletin",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SBAS",
    "meaning": "Satellite-Based Augmentation System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SBEW",
    "meaning": "Standard Basic Empty Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "SD",
    "meaning": "System Display",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SDAC",
    "meaning": "System Data Acquisition Concentrator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SDCU",
    "meaning": "Smoke Detection Control Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SDF",
    "meaning": "Simplified Directional Facility",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SEB",
    "meaning": "Service Evaluation Bulletin",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SEC",
    "meaning": "Spoiler Elevator Computer | Secondary Flight Control Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SELCAL",
    "meaning": "Selective Calling System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SEPDC",
    "meaning": "Secondary Electrical Power Distribution Center",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SFC",
    "meaning": "Specific Fuel Consumption",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "SFCC",
    "meaning": "Slat/Flap Control Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SFPI",
    "meaning": "Slats/Flaps Position Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SGU",
    "meaning": "Symbol Generator Unit",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SI",
    "meaning": "Slip Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SIAP",
    "meaning": "Standard Instrument Approach Procedure",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SIC",
    "meaning": "Second-in-Command",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SID",
    "meaning": "Standard Instrument Departure",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SIDA",
    "meaning": "Security Identification Display Area",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SIGMET",
    "meaning": "Significant Meteorological Information",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SL",
    "meaning": "Sea Level",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {"acronym": "SLT", "meaning": "Slat", "category": "Airspeeds & Performance"},
  {
    "acronym": "SM",
    "meaning": "Statute Mile",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SMS",
    "meaning": "Safety Management System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SNOWTAM",
    "meaning":
        "Special Series NOTAM Reporting Snow, Slush, Ice, or Standing Water on Movement Areas",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SOP",
    "meaning": "Standard Operating Procedure",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SOV",
    "meaning": "Shut-off Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SPAD",
    "meaning": "Scratchpad",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SPD/M",
    "meaning": "Speed-Mach",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "SPDB",
    "meaning": "Secondary Power Distribution Box",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SPECI",
    "meaning": "Aerodrome Special Meteorological Report",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SPL",
    "meaning": "Sound Pressure Level",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SPLR",
    "meaning": "Spoiler",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SPMG",
    "meaning": "Shorted Permanent Magnet Generator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SRE",
    "meaning": "Surveillance Radar Element of GCA",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SRM",
    "meaning": "Single-Pilot Resource Management | Structural Repair Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SRPS",
    "meaning": "Safe Redundant Power Supply",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SRS",
    "meaning": "Speed Reference System",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "SSALS",
    "meaning": "Simplified Short Approach Light System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SSALSR",
    "meaning":
        "Simplified Short Approach Lighting System with Runway Alignment Indicator Lights",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "SSB",
    "meaning": "Single Side Band",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SSCVR",
    "meaning": "Solid State Cockpit Voice Recorder",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SSEC",
    "meaning": "Static Source Error Correction",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "SSID",
    "meaning": "Supplemental Structural Inspection Document",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SSR",
    "meaning": "Secondary Surveillance Radar",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "STA",
    "meaning": "Straight-In Approach",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "STAB",
    "meaning": "Stabilizer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "STAR",
    "meaning": "Standard Terminal Arrival Route",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "STAT",
    "meaning": "Static",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "STBY",
    "meaning": "Standby",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "STC",
    "meaning": "Supplemental Type Certificate",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "sUA",
    "meaning": "Small Unmanned Aircraft",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "sUAS",
    "meaning": "Small Unmanned Aircraft System",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "SWY",
    "meaning": "Stopway",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "T/C",
    "meaning": "Top of Climb | Type Certificate",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "T/D",
    "meaning": "Top of Descent",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "T/F",
    "meaning": "Track of a Fixed Waypoint",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "T/R",
    "meaning": "Thrust Reverser",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "T2C",
    "meaning": "HP Compressor Inlet Temperature",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "T2CAS",
    "meaning": "Traffic and Terrain Collision Avoidance System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "T54",
    "meaning": "Low Pressure Turbine Inlet Temperature",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TA",
    "meaning": "Traffic Advisory",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TAA",
    "meaning": "Technically Advanced Aircraft",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TAC",
    "meaning": "Terminal Area Chart",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TACAN",
    "meaning": "Tactical Air Navigation System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TADB",
    "meaning": "Terrain / Airport Database",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TADD",
    "meaning": "Trim Air Drive Device",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TAF",
    "meaning": "Terminal Aerodrome Forecast",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TAR",
    "meaning": "Terminal Area Surveillance Radar",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TAS",
    "meaning": "True Airspeed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TAT",
    "meaning": "Total Air Temperature",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TAWS",
    "meaning": "Terrain Awareness and Warning System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TBV",
    "meaning": "Transient Bleed Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TC",
    "meaning": "True Course",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TCAS",
    "meaning": "Traffic Alert and Collision Avoidance System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TCC",
    "meaning":
        "Turbine Clearance Control | Thrust Control Computer | Turbine Case Cooling",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TCCS",
    "meaning": "Thrust Control Computer System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TCH",
    "meaning": "Threshold Crossing Height",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TCM",
    "meaning": "Thrust Control Malfunction",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TCS",
    "meaning": "Temperature Control System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TDP",
    "meaning": "Touchdown Point",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TDZE",
    "meaning": "Touchdown Zone Elevation",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TDZL",
    "meaning": "Touchdown Zone Lights",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TE",
    "meaning": "HP Stage Air Temperature",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TEC",
    "meaning": "Turbine Exhaust Case",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TEFO",
    "meaning": "Total Engine Flame Out",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TEM",
    "meaning": "Threat and Error Management",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TEMP",
    "meaning": "Temperature | Test and Evaluation Master Plan",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TEO",
    "meaning": "Engine Oil Temperature",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TFR",
    "meaning": "Temporary Flight Restriction",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TGL",
    "meaning": "Touch-and-Go Landing",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TH",
    "meaning": "True Heading",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "THL",
    "meaning": "Takeoff Hold Lights",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "THR",
    "meaning": "Thrust",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "THS",
    "meaning": "Trimmable Horizontal Stabilizer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TI",
    "meaning": "Thermal Index",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TIA",
    "meaning": "Type Inspection Authorization",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TIBS",
    "meaning": "Telephone Information Briefing Service",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TIC",
    "meaning": "Turbine Impingement Cooling",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TIR",
    "meaning": "Technical Incident Report | Type Inspection Report",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TIS-B",
    "meaning": "Traffic Information Service-Broadcast",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TIT",
    "meaning": "Turbine Inlet Temperature",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TK",
    "meaning": "Ground Track Angle",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TKE",
    "meaning": "Track Angle Error | Track Error",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TLA",
    "meaning": "Throttle Lever Angle",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TLC",
    "meaning": "Takeoff and Landing Chart Computation Program",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TMA",
    "meaning": "Terminal Control Area",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TMLB",
    "meaning": "Technical and Maintenance Logbook",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TO",
    "meaning": "Takeoff",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TO/APPR",
    "meaning": "Takeoff/Approach",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TOD",
    "meaning": "Takeoff Distance",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TODA",
    "meaning": "Takeoff Distance Available",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TOGA",
    "meaning": "Takeoff/Go Around",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TOGW",
    "meaning": "Takeoff Gross Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TOPA",
    "meaning": "Takeoff Performance Application",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TOR",
    "meaning": "Takeoff Run",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TORA",
    "meaning": "Takeoff Run Available",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TOW",
    "meaning": "Takeoff Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TPIC",
    "meaning": "Tire Pressure Indicating Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TPIS",
    "meaning": "Tire Pressure Indicating System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TPP",
    "meaning": "Terminal Procedures Publication",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TR",
    "meaning": "Transformer Rectifier | Thrust Reverser | Temporary Revision",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TRACON",
    "meaning": "Terminal Radar Approach Control",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TRC",
    "meaning": "Thrust Rating Computer",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TRK",
    "meaning": "Track | Track Angle",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TROPO",
    "meaning": "Tropopause",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TRP",
    "meaning": "Thrust Rate Panel - Thrust Rating Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TRSA",
    "meaning": "Terminal Radar Service Area",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TRT",
    "meaning": "Turn Round Time",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TRTO",
    "meaning": "Type Rating Training Organisation",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TRU",
    "meaning": "TRUE",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TS",
    "meaning": "Trim Sheet",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "TSA",
    "meaning": "Transportation Security Administration",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TSM",
    "meaning": "Trouble Shooting Manual",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TSO",
    "meaning": "Technical Service Order (FAA) | Technical Standard Order",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TT",
    "meaning": "Trim Tank",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TTG",
    "meaning": "Time to Go",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TTS",
    "meaning": "Trim Tank System",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TURB",
    "meaning": "Turbulence | Turbine",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TVBC",
    "meaning": "Turbine Vane and Blade Cooling",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TVC",
    "meaning": "Turbine Vane Cooling",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "TVOR",
    "meaning": "Terminal VOR",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TWR",
    "meaning": "Tower",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "TWY",
    "meaning": "Taxiway",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "TX",
    "meaning": "Transmission (TCAS to Transponder)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "U/S",
    "meaning": "Unserviceable",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "UA",
    "meaning": "Unmanned Aircraft",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "UAC",
    "meaning": "Upper Area Control Centre",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "UAT",
    "meaning": "Universal Access Transceiver",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "UF",
    "meaning": "Underfrequency",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "UHF",
    "meaning": "Ultra High Frequency",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "ULB",
    "meaning": "Underwater Locator Beacon",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ULD",
    "meaning": "Unit Load Device",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "UNICOM",
    "meaning":
        "Universal Communications (Advisory Frequency at Non-Towered Airports)",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "US",
    "meaning": "Under Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "UTA",
    "meaning": "Upper Control Area",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "UTC",
    "meaning": "Coordinated Universal Time",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "UV",
    "meaning": "Under Voltage",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "UWY",
    "meaning": "Upper Airway",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "V/L",
    "meaning": "VOR / Localizer",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "V/S",
    "meaning": "Vertical Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "V1",
    "meaning": "Takeoff Decision Speed (Critical Engine Failure Speed)",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "V2",
    "meaning": "Takeoff Safety Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "V2min",
    "meaning": "Minimum Takeoff Safety Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VA",
    "meaning":
        "Design Maneuvering Speed | Heading with an Altitude Termination",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VAP",
    "meaning": "Visual Approach Procedure",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VAR",
    "meaning": "Magnetic Variation",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "VASI",
    "meaning": "Visual Approach Slope Indicator",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VASIS",
    "meaning": "Visual Approach Slope Indicator System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VB",
    "meaning": "Design Speed for Maximum Gust Intensity",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VBV",
    "meaning": "Variable Bleed Valve",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "VC",
    "meaning": "Design Cruising Speed | Calibrated Airspeed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VD",
    "meaning": "Heading to a DME Distance | Design Diving Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VDA",
    "meaning": "Vertical Descent Angle",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VDEV",
    "meaning": "Vertical Deviation",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "VDF",
    "meaning": "Very High Frequency Direction Finding Station",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VDF/MDF",
    "meaning": "Demonstrated Flight Diving Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VDP",
    "meaning": "Visual Descent Point",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VDR",
    "meaning": "VHF Data Radio",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "VF",
    "meaning": "Design Flap Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VFE",
    "meaning": "Maximum Flap Extended Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VFEN",
    "meaning": "Predictive VFE at next flap/slat position",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VFG",
    "meaning": "Variable Frequency Generator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "VFR",
    "meaning": "Visual Flight Rules",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VFTO",
    "meaning": "Final Takeoff Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VH",
    "meaning": "Maximum Speed in Level Flight with Maximum Continuous Power",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VHF",
    "meaning": "Very High Frequency",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "VI",
    "meaning": "Heading to an Intercept",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VIB",
    "meaning": "Vibration",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "VIP",
    "meaning": "Video Integrator Processor (Weather Radar)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "VLE",
    "meaning": "Maximum Landing Gear Extended Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VLO",
    "meaning": "Maximum Landing Gear Operating Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VLOS",
    "meaning": "Visual Line-of-Sight",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "VMAX",
    "meaning": "Maximum Allowable Airspeed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VMC",
    "meaning":
        "Visual Meteorological Conditions | Minimum Control Speed with One Engine Inoperative",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VMCA",
    "meaning": "Minimum Control Airspeed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VMCG",
    "meaning": "Minimum Control Speed Ground",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "Vmin",
    "meaning": "Minimum Operating Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VMO",
    "meaning": "Maximum Operating Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VMO/MMO",
    "meaning": "Maximum Operating Limit Speed / Mach",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VMU",
    "meaning": "Minimum Unstick Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VNAV",
    "meaning": "Vertical Navigation",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VNE",
    "meaning": "Never-Exceed Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VNO",
    "meaning": "Maximum Structural Cruising Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VO",
    "meaning": "Visual Observer",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "VOLMET",
    "meaning": "Meteorological Information for Aircraft in Flight",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VOR",
    "meaning": "VHF Omnidirectional Range",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VOR.D",
    "meaning": "VOR-DME",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "VORTAC",
    "meaning": "Combined VOR and TACAN Navigational Facility",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VOT",
    "meaning": "VOR Test Facility",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "VQAR",
    "meaning": "Virtual QAR",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "VR",
    "meaning": "Rotation Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VR-HDG",
    "meaning": "Heading to a Radial",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "VREF",
    "meaning": "Landing Reference Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VS",
    "meaning": "Stall Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VS0",
    "meaning":
        "Stalling Speed or Minimum Steady Flight Speed in the Landing Configuration",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VS1",
    "meaning":
        "Stalling Speed or Minimum Steady Flight Speed in a Specified Configuration",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VSEL",
    "meaning": "Autothrottle Selected - Approach Speed",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "VSI",
    "meaning": "Vertical Speed Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "VSS",
    "meaning": "Stick Shaker Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VSW",
    "meaning": "Stall Warning Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VTOSS",
    "meaning": "Takeoff Safety Speed for Category A Rotorcraft",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VX",
    "meaning": "Speed of Best Angle of Climb",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "VY",
    "meaning": "Speed for Best Rate of Climb",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "W/V",
    "meaning": "Wind Direction and Speed",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "WA",
    "meaning": "Wind Angle",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "WAAS",
    "meaning": "Wide Area Augmentation System",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "WAI",
    "meaning": "Wing Anti-Ice",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "WBM",
    "meaning": "Weight and Balance Manual",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "WBS",
    "meaning": "Weight and Balance System",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "WCA",
    "meaning": "Wind Correction Angle",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "WDI",
    "meaning": "Wind Direction Indicator",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "WMAXOP",
    "meaning": "Maximum Operational Speed",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "WOW",
    "meaning": "Weight On Wheels",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "WPT",
    "meaning": "Waypoint",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "WR",
    "meaning": "Weather Radar",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "WS",
    "meaning": "Wind Speed | Windshear",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "WSCP",
    "meaning": "Warning and System Control Panel",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "WSDP",
    "meaning": "Warning and System Display",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "WSFO",
    "meaning": "Weather Service Forecast Office",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "WSHLD",
    "meaning": "Windshield",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "WW",
    "meaning": "Severe Weather Watch Bulletin",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "X FEED",
    "meaning": "Crossfeed",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "XCHECK",
    "meaning": "Crosscheck",
    "category": "Flight Ops, Manuals & Regulations"
  },
  {
    "acronym": "XPDR",
    "meaning": "Transponder",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "XPNDR",
    "meaning": "Transponder",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "XT",
    "meaning": "Reception (Transponder to TCAS)",
    "category": "Aircraft Systems & Avionics"
  },
  {
    "acronym": "XTK",
    "meaning":
        "Cross Track Deviation | Cross Track Error | Cross Track Distance",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "XWIND",
    "meaning": "Crosswind",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "ZFCG",
    "meaning": "Zero Fuel Center of Gravity",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "ZFW",
    "meaning": "Zero Fuel Weight",
    "category": "Airspeeds & Performance"
  },
  {
    "acronym": "Zp",
    "meaning": "Pressure Altitude",
    "category": "Navigation, ATC & Weather"
  },
  {
    "acronym": "Zpi",
    "meaning": "Indicated Pressure Altitude",
    "category": "Navigation, ATC & Weather"
  },
];

// =========================================================================
// AEROSPACE OBSIDIAN & SAPPHIRE TITANIUM PALETTE (ZERO YELLOW/RED/GREEN/PURPLE)
// =========================================================================
const Color kBgTop = Color(0xFF0E1A30);
const Color kBgMid = Color(0xFF091020);
const Color kBgBottom = Color(0xFF04070E);
const Color kSurface = Color(0xFF101B2E);
const Color kSurfaceElevated = Color(0xFF172640);
const Color kBorder = Color(0xFF223454);

// Cohesive Aviation Blue & Titanium Silver Spectrum
const Color kPrimary = Color(0xFF3B82F6); // Aerospace Sapphire Blue
const Color kPrimaryLight = Color(0xFF60A5FA); // Horizon Sky Blue
const Color kIceBlue = Color(0xFF93C5FD); // Glacier Ice Blue
const Color kTitanium = Color(0xFFCBD5E1); // Metallic Titanium Silver
const Color kTextPrimary = Color(0xFFF8FAFC); // Crisp White
const Color kTextSecondary = Color(0xFF94A3B8); // Cool Slate

const String kCatAll = 'All Categories';
const String kCatSystems = 'Aircraft Systems & Avionics';
const String kCatNav = 'Navigation, ATC & Weather';
const String kCatPerf = 'Airspeeds & Performance';
const String kCatOps = 'Flight Ops, Manuals & Regulations';

class AviationDictionaryPro extends StatefulWidget {
  final double? width;
  final double? height;
  final Future Function()? onTermsClick;
  final Future Function()? onPrivacyClick;
  final Future Function()? onContactUsClick;

  const AviationDictionaryPro({
    Key? key,
    this.width,
    this.height,
    this.onTermsClick,
    this.onPrivacyClick,
    this.onContactUsClick,
  }) : super(key: key);

  @override
  State<AviationDictionaryPro> createState() => _AviationDictionaryProState();
}

class _AviationDictionaryProState extends State<AviationDictionaryPro> {
  // =========================================================================
  // REVENUECAT CONFIGURATION (AVIATION DICTIONARY PLUS)
  // =========================================================================
  static const String _kAppleApiKey = 'appl_kGfaWFpdFycXlXFQsabCTGexiuy';
  static const String _kProEntitlementId = 'aviation_dict_pro';
  static const String _kDefaultLifetimePackageId = '\u0024rc_lifetime';
  static const String _kDirectProductId = 'com.aviationdictionaryplus.lifetime';

  // Deep Aerospace Accent for Gradient Depth (Sapphire Spectrum Only)
  static const Color _kPrimaryDeep = Color(0xFF1D4ED8);

  // Persist confirmed purchase across widget rebuilds in session
  static bool _sessionProConfirmed = false;

  // Saved bookmarks state
  List<String> _savedAcronyms = [];

  // Paywall & RevenueCat state
  bool _isPro = _sessionProConfirmed;
  bool _showPaywall = false;
  bool _listenerAttached = false;
  bool _isLoadingOfferings = false;
  bool _isPurchasing = false;
  bool _isRestoring = false;
  Package? _lifetimePackage;
  StoreProduct? _directProduct;
  String? _livePriceString;
  String? _lastLoadError;

  // Floating toast state
  String? _toastMessage;
  Color _toastAccent = kPrimaryLight;
  IconData _toastIcon = Icons.info_outline_rounded;
  Timer? _toastTimer;

  @override
  void initState() {
    super.initState();
    _loadSavedItems();
    _initRevenueCatCheck();
  }

  @override
  void dispose() {
    _toastTimer?.cancel();
    if (_listenerAttached && !kIsWeb) {
      try {
        Purchases.removeCustomerInfoUpdateListener(_onCustomerInfoUpdated);
      } catch (_) {}
      _listenerAttached = false;
    }
    super.dispose();
  }

  // =========================================================================
  // BOOKMARKS PERSISTENCE (ORIGINAL LOGIC PRESERVED)
  // =========================================================================
  Future<void> _loadSavedItems() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList('aviation_dict_pro_saved') ?? [];

      if (mounted) {
        setState(() {
          _savedAcronyms = saved;
        });
      }
    } catch (e) {
      // Ignore storage errors in web preview.
    }
  }

  Future<void> _toggleSave(String acronym) async {
    HapticFeedback.lightImpact();

    setState(() {
      if (_savedAcronyms.contains(acronym)) {
        _savedAcronyms.remove(acronym);
      } else {
        _savedAcronyms.add(acronym);
      }
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('aviation_dict_pro_saved', _savedAcronyms);
    } catch (e) {
      // Ignore storage errors in web preview.
    }
  }

  // =========================================================================
  // REVENUECAT SYNC & BULLETPROOF UNLOCK
  // =========================================================================
  bool _hasProAccess(CustomerInfo info) {
    if (info.entitlements.active.containsKey(_kProEntitlementId)) {
      return true;
    }
    if (info.entitlements.active.isNotEmpty) {
      return true;
    }
    final String? loadedProductId =
        _lifetimePackage?.storeProduct.identifier ?? _directProduct?.identifier;
    if (info.allPurchasedProductIdentifiers.contains(_kDirectProductId) ||
        (loadedProductId != null &&
            info.allPurchasedProductIdentifiers.contains(loadedProductId))) {
      return true;
    }
    for (final StoreTransaction tx in info.nonSubscriptionTransactions) {
      if (tx.productIdentifier == _kDirectProductId ||
          (loadedProductId != null &&
              tx.productIdentifier == loadedProductId)) {
        return true;
      }
    }
    return false;
  }

  CustomerInfo? _extractCustomerInfo(dynamic result) {
    if (result is CustomerInfo) {
      return result;
    }
    try {
      final dynamic info = result.customerInfo;
      if (info is CustomerInfo) {
        return info;
      }
    } catch (_) {}
    return null;
  }

  void _onCustomerInfoUpdated(CustomerInfo info) {
    final bool hasPro = _hasProAccess(info);
    if (hasPro) {
      _sessionProConfirmed = true;
    }
    if (!mounted) return;
    if (hasPro || !_sessionProConfirmed) {
      if (_isPro != hasPro) {
        setState(() {
          _isPro = hasPro;
          if (hasPro) {
            _showPaywall = false;
          }
        });
      }
    }
  }

  Future<void> _unlockProAccess({required String message}) async {
    _sessionProConfirmed = true;
    if (!mounted) return;
    HapticFeedback.heavyImpact();
    setState(() {
      _isPro = true;
      _showPaywall = false;
    });
    _showToast(message, isSuccess: true);
  }

  Future<bool> _ensureConfigured() async {
    if (kIsWeb) return false;
    try {
      final bool configured = await Purchases.isConfigured;
      if (!configured) {
        await Purchases.configure(PurchasesConfiguration(_kAppleApiKey));
      }
      if (!_listenerAttached) {
        Purchases.addCustomerInfoUpdateListener(_onCustomerInfoUpdated);
        _listenerAttached = true;
      }
      return true;
    } catch (e) {
      _lastLoadError = 'Config error: $e';
      return false;
    }
  }

  Future<void> _initRevenueCatCheck() async {
    if (kIsWeb) return;
    if (!await _ensureConfigured()) return;

    // 1) Instant check from local RevenueCat cache (fast & works offline)
    final bool cachedPro = await _refreshEntitlementStatus(forceFresh: false);

    // 2) Background live refresh + load product price if not yet unlocked
    if (!cachedPro) {
      await Future.wait([
        _refreshEntitlementStatus(forceFresh: true),
        _loadLifetimeOffering(),
      ]);
    }
  }

  Future<bool> _refreshEntitlementStatus({bool forceFresh = false}) async {
    if (!await _ensureConfigured()) return _isPro;
    try {
      if (forceFresh) {
        try {
          await Purchases.invalidateCustomerInfoCache();
        } catch (_) {}
      }
      final CustomerInfo info = await Purchases.getCustomerInfo();
      final bool hasPro = _hasProAccess(info);
      if (hasPro) {
        _sessionProConfirmed = true;
      }
      if (mounted && (hasPro || !_sessionProConfirmed)) {
        setState(() {
          _isPro = hasPro;
          if (hasPro) {
            _showPaywall = false;
          }
        });
      }
      return hasPro || _sessionProConfirmed;
    } catch (_) {
      return _isPro;
    }
  }

  Future<void> _loadLifetimeOffering() async {
    if (!await _ensureConfigured()) return;
    if (mounted) {
      setState(() {
        _isLoadingOfferings = true;
        _lastLoadError = null;
      });
    }
    try {
      final Offerings offerings = await Purchases.getOfferings();
      final Offering? targetOffering = offerings.current ??
          offerings.getOffering('default') ??
          (offerings.all.values.isNotEmpty ? offerings.all.values.first : null);

      if (targetOffering != null) {
        final Package? pkg = targetOffering.lifetime ??
            targetOffering.getPackage(_kDefaultLifetimePackageId) ??
            (targetOffering.availablePackages.isNotEmpty
                ? targetOffering.availablePackages.first
                : null);

        if (pkg != null && mounted) {
          setState(() {
            _lifetimePackage = pkg;
            _livePriceString = pkg.storeProduct.priceString;
            _lastLoadError = null;
          });
          return;
        }
      }

      final List<StoreProduct> directProducts = await Purchases.getProducts(
        [_kDirectProductId],
        productCategory: ProductCategory.nonSubscription,
      );

      if (directProducts.isNotEmpty && mounted) {
        setState(() {
          _directProduct = directProducts.first;
          _livePriceString = directProducts.first.priceString;
          _lastLoadError = null;
        });
        return;
      }

      _lastLoadError = 'Apple returned 0 products for $_kDirectProductId';
    } on PlatformException catch (e) {
      final String detail = e.message ?? e.details?.toString() ?? 'Load error';
      _lastLoadError = 'RC [${e.code}]: $detail';
    } catch (e) {
      _lastLoadError = 'Load error: $e';
    } finally {
      if (mounted) {
        setState(() => _isLoadingOfferings = false);
      }
    }
  }

  Future<void> _handlePurchaseLifetime() async {
    if (_isPurchasing || _isRestoring) return;
    if (kIsWeb) {
      _showToast('Purchases are available on iOS devices.');
      return;
    }

    HapticFeedback.mediumImpact();
    setState(() => _isPurchasing = true);

    try {
      if (_lifetimePackage == null && _directProduct == null) {
        await _loadLifetimeOffering();
      }
      final Package? pkg = _lifetimePackage;
      final StoreProduct? direct = _directProduct;

      if (pkg == null && direct == null) {
        if (mounted) {
          _showToast(
            _lastLoadError ??
                'Unable to load product right now. Please try again.',
            isError: true,
          );
        }
        return;
      }

      final dynamic purchaseResult = (pkg != null)
          ? await Purchases.purchasePackage(pkg)
          : await Purchases.purchaseStoreProduct(direct!);

      final CustomerInfo? directInfo = _extractCustomerInfo(purchaseResult);
      bool hasPro = directInfo != null && _hasProAccess(directInfo);
      if (!hasPro) {
        hasPro = await _refreshEntitlementStatus(forceFresh: true);
      }

      await _unlockProAccess(
        message: 'Lifetime Pro unlocked. Welcome aboard.',
      );
    } on PlatformException catch (e) {
      final PurchasesErrorCode code = PurchasesErrorHelper.getErrorCode(e);
      if (code == PurchasesErrorCode.productAlreadyPurchasedError) {
        try {
          await Purchases.invalidateCustomerInfoCache();
        } catch (_) {}
        try {
          final CustomerInfo restoredInfo = await Purchases.restorePurchases();
          if (_hasProAccess(restoredInfo)) {
            await _unlockProAccess(
              message: 'Purchase restored. Full access unlocked.',
            );
            return;
          }
        } catch (_) {}
      }
      if (code != PurchasesErrorCode.purchaseCancelledError && mounted) {
        final String errMsg = e.message ?? 'Please try again.';
        _showToast('Purchase error [${e.code}]: $errMsg', isError: true);
      }
    } catch (e) {
      if (mounted) {
        _showToast('Error: $e', isError: true);
      }
    } finally {
      if (mounted) {
        setState(() => _isPurchasing = false);
      }
    }
  }

  Future<void> _handleRestorePurchases() async {
    if (_isRestoring || _isPurchasing) return;
    if (kIsWeb) {
      _showToast('Restore is available on iOS devices.');
      return;
    }

    HapticFeedback.lightImpact();
    setState(() => _isRestoring = true);

    try {
      if (!await _ensureConfigured()) return;
      try {
        await Purchases.invalidateCustomerInfoCache();
      } catch (_) {}

      final CustomerInfo info = await Purchases.restorePurchases();
      final bool hasPro = _hasProAccess(info);
      if (!mounted) return;

      if (hasPro) {
        await _unlockProAccess(
          message: 'Purchase restored. Full access unlocked.',
        );
      } else {
        _showToast('No previous purchase found for this account.');
      }
    } catch (_) {
      if (mounted) {
        _showToast(
          'Restore failed. Check your connection and try again.',
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isRestoring = false);
      }
    }
  }

  void _openPaywall() {
    HapticFeedback.lightImpact();
    if (_livePriceString == null && !_isLoadingOfferings && !kIsWeb) {
      _loadLifetimeOffering();
    }
    setState(() => _showPaywall = true);
  }

  void _showToast(
    String message, {
    bool isSuccess = false,
    bool isError = false,
  }) {
    _toastTimer?.cancel();
    if (!mounted) return;
    setState(() {
      _toastMessage = message;
      _toastAccent = isSuccess
          ? kIceBlue
          : isError
              ? kTitanium
              : kPrimaryLight;
      _toastIcon = isSuccess
          ? Icons.check_circle_outline_rounded
          : isError
              ? Icons.error_outline_rounded
              : Icons.info_outline_rounded;
    });
    _toastTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _toastMessage = null);
      }
    });
  }

  // =========================================================================
  // ROOT BUILD
  // =========================================================================
  @override
  Widget build(BuildContext context) {
    final bool unlocked = _isPro || _sessionProConfirmed;

    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? double.infinity,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: kBgBottom,
        ),
        home: Stack(
          children: [
            Positioned.fill(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: unlocked
                    ? KeyedSubtree(
                        key: const ValueKey('aviation_dict_unlocked'),
                        child: _AviationMainShell(
                          savedAcronyms: _savedAcronyms,
                          onToggleSave: _toggleSave,
                          onTermsClick: widget.onTermsClick,
                          onPrivacyClick: widget.onPrivacyClick,
                        ),
                      )
                    : _showPaywall
                        ? KeyedSubtree(
                            key: const ValueKey('aviation_dict_paywall'),
                            child: _buildPaywallScreen(),
                          )
                        : KeyedSubtree(
                            key: const ValueKey('aviation_dict_locked_gate'),
                            child: _buildLockedGateScreen(),
                          ),
              ),
            ),
            if (_toastMessage != null)
              Positioned(
                left: 20,
                right: 20,
                top: 0,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Material(
                          color: Colors.transparent,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 11,
                            ),
                            decoration: BoxDecoration(
                              color: kSurfaceElevated.withOpacity(0.96),
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(
                                color: _toastAccent.withOpacity(0.55),
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x66000000),
                                  blurRadius: 18,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(_toastIcon, color: _toastAccent, size: 18),
                                const SizedBox(width: 10),
                                Flexible(
                                  child: Text(
                                    _toastMessage!,
                                    style: const TextStyle(
                                      color: kTextPrimary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // =========================================================================
  // LOCKED GATE SCREEN (AEROSPACE SAPPHIRE & TITANIUM — NO LOGO, NO TERMS)
  // =========================================================================
  Widget _buildLockedGateScreen() {
    return Scaffold(
      backgroundColor: kBgBottom,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.45, 1.0],
            colors: [kBgTop, kBgMid, kBgBottom],
          ),
        ),
        child: Stack(
          children: [
            // Aerospace Sapphire Ambient Glow (Top Right)
            Positioned(
              top: -95,
              right: -65,
              child: IgnorePointer(
                child: Container(
                  width: 270,
                  height: 270,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        kPrimary.withOpacity(0.22),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Steel Horizon Ambient Glow (Bottom Left)
            Positioned(
              bottom: 50,
              left: -85,
              child: IgnorePointer(
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        kIceBlue.withOpacity(0.10),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Subtle Aerospace HUD Grid Lines
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _AerospaceHudGridPainter(),
                ),
              ),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final bool isTablet = constraints.maxWidth >= 650;
                  return CustomScrollView(
                    physics: const ClampingScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            isTablet ? 36 : 24,
                            24,
                            isTablet ? 36 : 24,
                            20,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 400),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Spacer(flex: 2),

                                  // Main Aerospace Locked Card
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(
                                      24,
                                      28,
                                      24,
                                      24,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          kSurfaceElevated.withOpacity(0.88),
                                          kSurface.withOpacity(0.96),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(
                                        color: kPrimary.withOpacity(0.45),
                                        width: 1.3,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: kPrimary.withOpacity(0.16),
                                          blurRadius: 28,
                                          spreadRadius: 1,
                                        ),
                                        const BoxShadow(
                                          color: Color(0xA6000000),
                                          blurRadius: 32,
                                          offset: Offset(0, 14),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Center(
                                          child: Container(
                                            width: 58,
                                            height: 58,
                                            decoration: BoxDecoration(
                                              color: kBgMid,
                                              borderRadius:
                                                  BorderRadius.circular(17),
                                              border: Border.all(
                                                color: kPrimaryLight
                                                    .withOpacity(0.55),
                                                width: 1.3,
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: kPrimary
                                                      .withOpacity(0.28),
                                                  blurRadius: 16,
                                                ),
                                              ],
                                            ),
                                            child: const Icon(
                                              Icons.lock_outline_rounded,
                                              color: kPrimaryLight,
                                              size: 27,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Center(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 11,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: kPrimary.withOpacity(0.16),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color: kPrimaryLight
                                                    .withOpacity(0.42),
                                              ),
                                            ),
                                            child: const Text(
                                              'PRO ACCESS REQUIRED',
                                              style: TextStyle(
                                                color: kIceBlue,
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.w800,
                                                letterSpacing: 1.1,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 14),
                                        const Text(
                                          'Unlock Aviation Dictionary',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: kTextPrimary,
                                            fontSize: 21,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 0.2,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        const Text(
                                          'Unlock full lifetime access to all 1,241+ verified aviation acronyms, 4 pilot categories, study flashcards, and offline bookmarks.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: kTextSecondary,
                                            fontSize: 13.5,
                                            height: 1.48,
                                          ),
                                        ),
                                        const SizedBox(height: 18),

                                        // Highlight Pills (Sapphire & Titanium Spectrum)
                                        Wrap(
                                          alignment: WrapAlignment.center,
                                          spacing: 8,
                                          runSpacing: 8,
                                          children: [
                                            _buildGateChip(
                                              Icons.menu_book_rounded,
                                              '${aviationData.length} Terms',
                                              kPrimaryLight,
                                            ),
                                            _buildGateChip(
                                              Icons.auto_awesome_rounded,
                                              'Flashcards',
                                              kIceBlue,
                                            ),
                                            _buildGateChip(
                                              Icons.offline_pin_rounded,
                                              '100% Offline',
                                              kTitanium,
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 24),

                                        // Primary Sapphire Unlock Button -> Opens Paywall Screen
                                        GestureDetector(
                                          onTap: _openPaywall,
                                          child: Container(
                                            height: 52,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              gradient: const LinearGradient(
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                                colors: [
                                                  kPrimaryLight,
                                                  kPrimary,
                                                  _kPrimaryDeep,
                                                ],
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: kPrimary
                                                      .withOpacity(0.42),
                                                  blurRadius: 16,
                                                  offset: const Offset(0, 6),
                                                ),
                                              ],
                                            ),
                                            child: const Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.lock_open_rounded,
                                                  color: Colors.white,
                                                  size: 19,
                                                ),
                                                SizedBox(width: 8),
                                                Text(
                                                  'Unlock Now',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 15.5,
                                                    fontWeight: FontWeight.w900,
                                                    letterSpacing: 0.3,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Restore Purchases Button (Hidden once Pro)
                                  if (!_isPro) ...[
                                    const SizedBox(height: 18),
                                    Center(
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: _isRestoring
                                              ? null
                                              : _handleRestorePurchases,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 10,
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(
                                                  Icons.restore_rounded,
                                                  size: 16,
                                                  color: kTextSecondary,
                                                ),
                                                const SizedBox(width: 6),
                                                Text(
                                                  _isRestoring
                                                      ? 'Restoring...'
                                                      : 'Restore Purchases',
                                                  style: const TextStyle(
                                                    color: kTextSecondary,
                                                    fontSize: 13.5,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],

                                  const Spacer(flex: 2),
                                  const SizedBox(height: 12),

                                  // Legal & Contact Footer
                                  Wrap(
                                    alignment: WrapAlignment.center,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: 2,
                                    runSpacing: 4,
                                    children: [
                                      _buildPaywallFooterAction(
                                        label: 'Privacy Policy',
                                        onTap: () async {
                                          await widget.onPrivacyClick?.call();
                                        },
                                      ),
                                      _buildPaywallDot(),
                                      _buildPaywallFooterAction(
                                        label: 'Terms of Use',
                                        onTap: () async {
                                          await widget.onTermsClick?.call();
                                        },
                                      ),
                                      _buildPaywallDot(),
                                      _buildPaywallFooterAction(
                                        label: 'Contact & Support',
                                        onTap: () async {
                                          await widget.onContactUsClick?.call();
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGateChip(IconData icon, String label, Color accent) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.28),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: accent.withOpacity(0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: accent, size: 14),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: kTextPrimary,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // PAYWALL SCREEN (AEROSPACE OBSIDIAN & SAPPHIRE TITANIUM PALETTE)
  // =========================================================================
  Widget _buildPaywallScreen() {
    return Scaffold(
      backgroundColor: kBgBottom,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.45, 1.0],
            colors: [kBgTop, kBgMid, kBgBottom],
          ),
        ),
        child: Stack(
          children: [
            // Aerospace Sapphire Ambient Glow (Top Right)
            Positioned(
              top: -95,
              right: -65,
              child: IgnorePointer(
                child: Container(
                  width: 270,
                  height: 270,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        kPrimary.withOpacity(0.24),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Steel Horizon Ambient Glow (Bottom Left)
            Positioned(
              bottom: 50,
              left: -85,
              child: IgnorePointer(
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        kIceBlue.withOpacity(0.11),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Subtle Aerospace HUD Grid Lines
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _AerospaceHudGridPainter(),
                ),
              ),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final bool isTablet = constraints.maxWidth >= 650;
                  return CustomScrollView(
                    physics: const ClampingScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            isTablet ? 36 : 24,
                            12,
                            isTablet ? 36 : 24,
                            18,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 440),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Top Bar: Pro Badge + Close Button
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: kPrimary.withOpacity(0.16),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          border: Border.all(
                                            color:
                                                kPrimaryLight.withOpacity(0.45),
                                          ),
                                        ),
                                        child: const Text(
                                          'LIFETIME PRO',
                                          style: TextStyle(
                                            color: kIceBlue,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1.2,
                                          ),
                                        ),
                                      ),
                                      Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () => setState(
                                              () => _showPaywall = false),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          child: Container(
                                            width: 34,
                                            height: 34,
                                            decoration: BoxDecoration(
                                              color: kSurface,
                                              shape: BoxShape.circle,
                                              border:
                                                  Border.all(color: kBorder),
                                            ),
                                            child: const Icon(
                                              Icons.close_rounded,
                                              color: kTextSecondary,
                                              size: 18,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const Spacer(flex: 2),

                                  // Pro Emblem & Headline (No App Logo)
                                  Center(
                                    child: Container(
                                      width: 64,
                                      height: 64,
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            kSurfaceElevated,
                                            kSurface,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                          color:
                                              kPrimaryLight.withOpacity(0.55),
                                          width: 1.5,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: kPrimary.withOpacity(0.32),
                                            blurRadius: 24,
                                            spreadRadius: 1,
                                          ),
                                        ],
                                      ),
                                      child: const Icon(
                                        Icons.workspace_premium_rounded,
                                        color: kPrimaryLight,
                                        size: 32,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  const Text(
                                    'Aviation Dictionary Plus',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: kTextPrimary,
                                      fontSize: 26,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Your complete offline pilot acronym reference. Pay once, own forever.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: kTextSecondary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      height: 1.38,
                                    ),
                                  ),

                                  const SizedBox(height: 26),

                                  // 5 App Features Card
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 18,
                                      vertical: 18,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          kSurfaceElevated.withOpacity(0.78),
                                          kSurface.withOpacity(0.95),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: kPrimary.withOpacity(0.35),
                                        width: 1.2,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.35),
                                          blurRadius: 16,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        _buildPaywallFeatureLine(
                                          '1,241+ verified pilot acronyms & detailed definitions',
                                        ),
                                        const SizedBox(height: 14),
                                        _buildPaywallFeatureLine(
                                          'Instant smart search, A–Z index & 4 aviation categories',
                                        ),
                                        const SizedBox(height: 14),
                                        _buildPaywallFeatureLine(
                                          'Interactive Pilot Study Flashcards for checkride prep',
                                        ),
                                        const SizedBox(height: 14),
                                        _buildPaywallFeatureLine(
                                          'Unlimited saved bookmarks & one-tap clipboard copy',
                                        ),
                                        const SizedBox(height: 14),
                                        _buildPaywallFeatureLine(
                                          '100% offline ready — one-time unlock, all future updates',
                                        ),
                                      ],
                                    ),
                                  ),

                                  const Spacer(flex: 3),
                                  const SizedBox(height: 22),

                                  // Lifetime Price Strip
                                  Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: (_livePriceString == null &&
                                              !_isLoadingOfferings &&
                                              !kIsWeb)
                                          ? _loadLifetimeOffering
                                          : null,
                                      borderRadius: BorderRadius.circular(16),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 18,
                                          vertical: 16,
                                        ),
                                        decoration: BoxDecoration(
                                          color: kSurfaceElevated,
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          border: Border.all(
                                            color:
                                                kPrimaryLight.withOpacity(0.55),
                                            width: 1.4,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            const Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Lifetime Access',
                                                    style: TextStyle(
                                                      color: kTextPrimary,
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                    ),
                                                  ),
                                                  SizedBox(height: 3),
                                                  Text(
                                                    'One-time purchase • No subscription',
                                                    style: TextStyle(
                                                      color: kTextSecondary,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            if (_isLoadingOfferings)
                                              const SizedBox(
                                                width: 18,
                                                height: 18,
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                          Color>(
                                                    kPrimaryLight,
                                                  ),
                                                ),
                                              )
                                            else if (_livePriceString != null)
                                              Text(
                                                _livePriceString!,
                                                style: const TextStyle(
                                                  color: kIceBlue,
                                                  fontSize: 21,
                                                  fontWeight: FontWeight.w900,
                                                ),
                                              )
                                            else
                                              const Text(
                                                'Once',
                                                style: TextStyle(
                                                  color: kIceBlue,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 14),

                                  // Primary Sapphire CTA Button
                                  GestureDetector(
                                    onTap: _isPurchasing
                                        ? null
                                        : _handlePurchaseLifetime,
                                    child: Container(
                                      height: 54,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: _isPurchasing
                                              ? [
                                                  kPrimaryLight
                                                      .withOpacity(0.65),
                                                  _kPrimaryDeep
                                                      .withOpacity(0.65),
                                                ]
                                              : const [
                                                  kPrimaryLight,
                                                  kPrimary,
                                                  _kPrimaryDeep,
                                                ],
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: kPrimary.withOpacity(0.42),
                                            blurRadius: 16,
                                            offset: const Offset(0, 6),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: _isPurchasing
                                            ? const SizedBox(
                                                width: 22,
                                                height: 22,
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2.3,
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                          Color>(
                                                    Colors.white,
                                                  ),
                                                ),
                                              )
                                            : Text(
                                                _livePriceString != null
                                                    ? 'Unlock Lifetime • $_livePriceString'
                                                    : 'Unlock Lifetime',
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w900,
                                                  letterSpacing: 0.3,
                                                ),
                                              ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 18),

                                  // Paywall Footer Links: Restore Purchases | Privacy Policy | Terms of Use | Contact & Support
                                  Wrap(
                                    alignment: WrapAlignment.center,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: 2,
                                    runSpacing: 4,
                                    children: [
                                      if (!_isPro) ...[
                                        _buildPaywallFooterAction(
                                          label: _isRestoring
                                              ? 'Restoring...'
                                              : 'Restore Purchases',
                                          onTap: _isRestoring
                                              ? () {}
                                              : _handleRestorePurchases,
                                        ),
                                        _buildPaywallDot(),
                                      ],
                                      _buildPaywallFooterAction(
                                        label: 'Privacy Policy',
                                        onTap: () async {
                                          await widget.onPrivacyClick?.call();
                                        },
                                      ),
                                      _buildPaywallDot(),
                                      _buildPaywallFooterAction(
                                        label: 'Terms of Use',
                                        onTap: () async {
                                          await widget.onTermsClick?.call();
                                        },
                                      ),
                                      _buildPaywallDot(),
                                      _buildPaywallFooterAction(
                                        label: 'Contact & Support',
                                        onTap: () async {
                                          await widget.onContactUsClick?.call();
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaywallFeatureLine(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: kPrimary.withOpacity(0.18),
            shape: BoxShape.circle,
            border: Border.all(color: kPrimaryLight.withOpacity(0.55)),
          ),
          child: const Icon(
            Icons.check_rounded,
            color: kIceBlue,
            size: 13,
          ),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: kTextPrimary,
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              height: 1.32,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaywallFooterAction({
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
          child: Text(
            label,
            style: const TextStyle(
              color: kTextSecondary,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaywallDot() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Text(
        '•',
        style: TextStyle(
          color: kPrimaryLight.withOpacity(0.45),
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _AerospaceHudGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint linePaint = Paint()
      ..color = kPrimaryLight.withOpacity(0.035)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const double step = 44.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AviationMainShell extends StatefulWidget {
  final List<String> savedAcronyms;
  final Function(String) onToggleSave;
  final Future Function()? onTermsClick;
  final Future Function()? onPrivacyClick;

  const _AviationMainShell({
    Key? key,
    required this.savedAcronyms,
    required this.onToggleSave,
    this.onTermsClick,
    this.onPrivacyClick,
  }) : super(key: key);

  @override
  State<_AviationMainShell> createState() => _AviationMainShellState();
}

class _AviationMainShellState extends State<_AviationMainShell> {
  int _activeTab = 0;

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _savedSearchController = TextEditingController();
  final ScrollController _dictScrollController = ScrollController();

  String _selectedCategory = kCatAll;
  String _selectedLetter = 'ALL';
  String _flashcardCategory = kCatAll;

  int _flashcardIndex = 0;
  bool _flashcardRevealed = false;

  final List<String> _categories = [
    kCatAll,
    kCatSystems,
    kCatNav,
    kCatPerf,
    kCatOps,
  ];

  final List<String> _alphabet = [
    'ALL',
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H',
    'I',
    'J',
    'K',
    'L',
    'M',
    'N',
    'O',
    'P',
    'Q',
    'R',
    'S',
    'T',
    'U',
    'V',
    'W',
    'X',
    'Y',
    'Z',
  ];

  @override
  void initState() {
    super.initState();
    if (aviationData.isNotEmpty) {
      _flashcardIndex =
          DateTime.now().millisecondsSinceEpoch % aviationData.length;
    }
    _searchController.addListener(_refreshState);
    _savedSearchController.addListener(_refreshState);
  }

  void _refreshState() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _searchController.removeListener(_refreshState);
    _savedSearchController.removeListener(_refreshState);
    _searchController.dispose();
    _savedSearchController.dispose();
    _dictScrollController.dispose();
    super.dispose();
  }

  // Unified Aerospace Blue & Titanium Silver accents (No yellow/red/green/purple)
  Color _getCategoryColor(String category) {
    if (category == kCatSystems) {
      return kPrimary;
    } else if (category == kCatNav) {
      return kPrimaryLight;
    } else if (category == kCatPerf) {
      return kIceBlue;
    } else if (category == kCatOps) {
      return kTitanium;
    }
    return kPrimaryLight;
  }

  IconData _getCategoryIcon(String category) {
    if (category == kCatSystems) {
      return Icons.memory_rounded;
    } else if (category == kCatNav) {
      return Icons.radar_rounded;
    } else if (category == kCatPerf) {
      return Icons.speed_rounded;
    } else if (category == kCatOps) {
      return Icons.menu_book_rounded;
    }
    return Icons.apps_rounded;
  }

  String _getShortCategory(String category) {
    if (category == kCatAll) {
      return 'All';
    } else if (category == kCatSystems) {
      return 'Systems & Avionics';
    } else if (category == kCatNav) {
      return 'Nav, ATC & Weather';
    } else if (category == kCatPerf) {
      return 'Speeds & Perf';
    } else if (category == kCatOps) {
      return 'Flight Ops & Regs';
    }
    return category;
  }

  String _getCategorySubtitle(String category) {
    if (category == kCatSystems) {
      return 'ECAM, EICAS, ADIRS, Hydraulics & Avionics';
    } else if (category == kCatNav) {
      return 'ILS, RNAV, METAR, QNH, ATC & Lighting';
    } else if (category == kCatPerf) {
      return 'V-Speeds, Weights, TORA, Mach & Climb';
    } else if (category == kCatOps) {
      return 'MEL, QRH, FCOM, CRM, ICAO & Regulations';
    }
    return 'Complete Pilot Reference';
  }

  int _matchPriority(Map<String, String> item, String query) {
    final acr = (item['acronym'] ?? '').toLowerCase();
    if (acr == query) {
      return 0;
    } else if (acr.startsWith(query)) {
      return 1;
    } else if (acr.contains(query)) {
      return 2;
    }
    return 3;
  }

  List<Map<String, String>> _getFilteredDictionary() {
    final query = _searchController.text.trim().toLowerCase();

    final results = aviationData.where((item) {
      final acr = item['acronym'] ?? '';
      final meaning = item['meaning'] ?? '';
      final cat = item['category'] ?? '';

      final matchesCat =
          _selectedCategory == kCatAll || cat == _selectedCategory;

      final matchesLetter = _selectedLetter == 'ALL' ||
          acr.toUpperCase().startsWith(_selectedLetter);

      final matchesQuery = query.isEmpty ||
          acr.toLowerCase().contains(query) ||
          meaning.toLowerCase().contains(query);

      return matchesCat && matchesLetter && matchesQuery;
    }).toList();

    if (query.isNotEmpty) {
      results.sort((a, b) {
        final pa = _matchPriority(a, query);
        final pb = _matchPriority(b, query);
        if (pa != pb) {
          return pa.compareTo(pb);
        }
        return (a['acronym'] ?? '')
            .toUpperCase()
            .compareTo((b['acronym'] ?? '').toUpperCase());
      });
    }

    return results;
  }

  List<Map<String, String>> _getFilteredSaved() {
    final query = _savedSearchController.text.trim().toLowerCase();

    return aviationData.where((item) {
      final acr = item['acronym'] ?? '';
      final meaning = item['meaning'] ?? '';

      if (!widget.savedAcronyms.contains(acr)) {
        return false;
      }

      if (query.isEmpty) {
        return true;
      }

      return acr.toLowerCase().contains(query) ||
          meaning.toLowerCase().contains(query);
    }).toList();
  }

  List<Map<String, String>> _getFlashcardPool() {
    if (_flashcardCategory == kCatAll) {
      return aviationData;
    }
    return aviationData
        .where((item) => item['category'] == _flashcardCategory)
        .toList();
  }

  int _countForCategory(String category) {
    if (category == kCatAll) {
      return aviationData.length;
    }
    return aviationData.where((item) => item['category'] == category).length;
  }

  void _openCategory(String category) {
    HapticFeedback.selectionClick();
    setState(() {
      _selectedCategory = category;
      _selectedLetter = 'ALL';
      _searchController.clear();
      _activeTab = 0;
    });
    if (_dictScrollController.hasClients) {
      _dictScrollController.jumpTo(0);
    }
  }

  void _nextFlashcard() {
    final pool = _getFlashcardPool();
    if (pool.isEmpty) {
      return;
    }
    HapticFeedback.selectionClick();
    setState(() {
      final jump = (DateTime.now().microsecondsSinceEpoch % 17) + 1;
      _flashcardIndex = (_flashcardIndex + jump) % pool.length;
      _flashcardRevealed = false;
    });
  }

  void _copyTerm(Map<String, String> item) {
    final acr = item['acronym'] ?? '';
    final meaning = item['meaning'] ?? '';

    Clipboard.setData(ClipboardData(text: '$acr - $meaning'));
    HapticFeedback.selectionClick();

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: kBorder),
        ),
        backgroundColor: kSurfaceElevated,
        duration: const Duration(milliseconds: 900),
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded,
                color: kPrimaryLight, size: 17),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Copied $acr to clipboard',
                style: const TextStyle(
                  color: kTextPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleToggleSave(String acr) {
    final wasSaved = widget.savedAcronyms.contains(acr);
    widget.onToggleSave(acr);

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: wasSaved ? kBorder : kPrimary.withOpacity(0.55),
          ),
        ),
        backgroundColor: wasSaved ? kSurface : const Color(0xFF15294A),
        duration: const Duration(milliseconds: 900),
        content: Row(
          children: [
            Icon(
              wasSaved ? Icons.bookmark_border : Icons.bookmark,
              color: wasSaved ? kTextSecondary : kPrimaryLight,
              size: 17,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                wasSaved
                    ? 'Removed $acr from bookmarks'
                    : 'Saved $acr to bookmarks',
                style: const TextStyle(
                  color: kTextPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAboutSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext ctx) {
        return Container(
          margin: const EdgeInsets.fromLTRB(12, 0, 12, 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF162540), Color(0xFF0A1120)],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: kPrimary.withOpacity(0.45), width: 1.1),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [kPrimaryLight, Color(0xFF1D4ED8)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.flight_takeoff_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Aviation Dictionary Pro',
                            style: TextStyle(
                              color: kTextPrimary,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${aviationData.length} Verified Offline Pilot Acronyms',
                            style: const TextStyle(
                              color: kTextSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.28),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: kBorder),
                  ),
                  child: const Text(
                    'For study and training reference only. Always consult official airline manuals, aircraft FCOM/QRH, and current aviation authority publications for operational flight decisions.',
                    style: TextStyle(
                      color: kTextSecondary,
                      fontSize: 12,
                      height: 1.45,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          if (widget.onTermsClick != null) {
                            widget.onTermsClick!();
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: kTextPrimary,
                          side: const BorderSide(color: kBorder),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Terms of Use'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          if (widget.onPrivacyClick != null) {
                            widget.onPrivacyClick!();
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: kTextPrimary,
                          side: const BorderSide(color: kBorder),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Privacy Policy'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showTermDetails(Map<String, String> item) {
    final acr = item['acronym'] ?? '';
    final meaning = item['meaning'] ?? '';
    final cat = item['category'] ?? '';
    final catColor = _getCategoryColor(cat);

    final parts = meaning
        .split('|')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext ctx) {
        final isSaved = widget.savedAcronyms.contains(acr);

        return Container(
          margin: const EdgeInsets.fromLTRB(12, 0, 12, 16),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF162540), Color(0xFF0A1120)],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: catColor.withOpacity(0.5),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.6),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: kTextSecondary.withOpacity(0.35),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: catColor.withOpacity(0.16),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: catColor.withOpacity(0.45)),
                      ),
                      child: Text(
                        acr,
                        style: TextStyle(
                          color: catColor,
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                          fontFamily: 'monospace',
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: const Icon(Icons.close, color: kTextSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: kBorder),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_getCategoryIcon(cat), color: catColor, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        cat,
                        style: TextStyle(
                          color: catColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'DEFINITION',
                  style: TextStyle(
                    color: kTextSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Column(
                  children: parts.asMap().entries.map((entry) {
                    return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.28),
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(color: kBorder),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          parts.length > 1
                              ? Container(
                                  width: 20,
                                  height: 20,
                                  margin: const EdgeInsets.only(
                                    right: 10,
                                    top: 1,
                                  ),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: catColor.withOpacity(0.18),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Text(
                                    '${entry.key + 1}',
                                    style: TextStyle(
                                      color: catColor,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: const TextStyle(
                                color: kTextPrimary,
                                fontSize: 15,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _copyTerm(item),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: kTextPrimary,
                          side: const BorderSide(color: kBorder),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        label: const Text(
                          'Copy',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          _handleToggleSave(acr);
                          Navigator.pop(ctx);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              isSaved ? kSurfaceElevated : kPrimary,
                          foregroundColor: isSaved ? kIceBlue : Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: isSaved
                                ? BorderSide(color: kPrimary.withOpacity(0.5))
                                : BorderSide.none,
                          ),
                        ),
                        icon: Icon(
                          isSaved ? Icons.bookmark : Icons.bookmark_border,
                          size: 18,
                        ),
                        label: Text(
                          isSaved ? 'Remove' : 'Save Term',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgBottom,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.45, 1.0],
            colors: [kBgTop, kBgMid, kBgBottom],
          ),
        ),
        child: Stack(
          children: [
            // Aerospace Sapphire Ambient Glow (Top Right)
            Positioned(
              top: -95,
              right: -65,
              child: IgnorePointer(
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        kPrimary.withOpacity(0.20),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Steel Horizon Ambient Glow (Bottom Left)
            Positioned(
              bottom: 50,
              left: -85,
              child: IgnorePointer(
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        kIceBlue.withOpacity(0.10),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  _buildHeader(),
                  Expanded(
                    child: IndexedStack(
                      index: _activeTab,
                      children: [
                        _buildDictionaryTab(),
                        _buildCategoriesTab(),
                        _buildSavedTab(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [kPrimaryLight, Color(0xFF1D4ED8)],
              ),
              borderRadius: BorderRadius.circular(11),
              boxShadow: [
                BoxShadow(
                  color: kPrimary.withOpacity(0.35),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.flight_takeoff_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Aviation Dictionary',
                      style: TextStyle(
                        color: kTextPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [kPrimary, Color(0xFF1D4ED8)],
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'PRO',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: kPrimaryLight,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${aviationData.length} Pilot Terms • Offline Ready',
                      style: const TextStyle(
                        color: kTextSecondary,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          InkWell(
            onTap: _showAboutSheet,
            borderRadius: BorderRadius.circular(11),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: kSurface.withOpacity(0.92),
                borderRadius: BorderRadius.circular(11),
                border: Border.all(color: kBorder),
              ),
              child: const Icon(
                Icons.info_outline_rounded,
                color: kTextSecondary,
                size: 19,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDictionaryTab() {
    final items = _getFilteredDictionary();
    final hasFilters = _selectedCategory != kCatAll ||
        _selectedLetter != 'ALL' ||
        _searchController.text.isNotEmpty;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  kSurfaceElevated.withOpacity(0.75),
                  kSurface.withOpacity(0.95),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: kBorder),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.24),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: kTextPrimary, fontSize: 14.5),
              decoration: InputDecoration(
                hintText: 'Search acronym or meaning (e.g. QNH, ECAM, V1)...',
                hintStyle: TextStyle(
                  color: kTextSecondary.withOpacity(0.75),
                  fontSize: 13,
                ),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: kPrimaryLight,
                  size: 20,
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.close_rounded,
                          color: kTextSecondary,
                          size: 18,
                        ),
                        onPressed: () {
                          _searchController.clear();
                          FocusScope.of(context).unfocus();
                        },
                      )
                    : const SizedBox.shrink(),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 11,
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 33,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _categories.length,
            itemBuilder: (BuildContext context, int index) {
              final cat = _categories[index];
              final selected = _selectedCategory == cat;
              final accent = _getCategoryColor(cat);

              return Padding(
                padding: const EdgeInsets.only(right: 7),
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() {
                      _selectedCategory = cat;
                    });
                    if (_dictScrollController.hasClients) {
                      _dictScrollController.jumpTo(0);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 11),
                    decoration: BoxDecoration(
                      gradient: selected
                          ? LinearGradient(
                              colors: [
                                accent.withOpacity(0.28),
                                accent.withOpacity(0.12),
                              ],
                            )
                          : null,
                      color: selected ? null : kSurface.withOpacity(0.78),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: selected ? accent : kBorder,
                        width: selected ? 1.2 : 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getCategoryIcon(cat),
                          size: 13,
                          color: selected ? accent : kTextSecondary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          _getShortCategory(cat),
                          style: TextStyle(
                            color: selected ? kTextPrimary : kTextSecondary,
                            fontSize: 12,
                            fontWeight:
                                selected ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 7),
        SizedBox(
          height: 29,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _alphabet.length,
            itemBuilder: (BuildContext context, int index) {
              final letter = _alphabet[index];
              final selected = _selectedLetter == letter;

              return Padding(
                padding: const EdgeInsets.only(right: 5),
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    FocusScope.of(context).unfocus();
                    setState(() {
                      _selectedLetter = letter;
                    });
                    if (_dictScrollController.hasClients) {
                      _dictScrollController.jumpTo(0);
                    }
                  },
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: letter == 'ALL' ? 42 : 30,
                    ),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 7),
                    decoration: BoxDecoration(
                      gradient: selected
                          ? const LinearGradient(
                              colors: [kPrimaryLight, kPrimary],
                            )
                          : null,
                      color: selected ? null : kSurface.withOpacity(0.68),
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(
                        color: selected ? kPrimaryLight : kBorder,
                      ),
                    ),
                    child: Text(
                      letter,
                      style: TextStyle(
                        color: selected ? Colors.white : kTextSecondary,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 7, 16, 4),
          child: Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: kPrimaryLight,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              Text(
                'SHOWING ${items.length} OF ${aviationData.length} TERMS',
                style: const TextStyle(
                  color: kTextSecondary,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.9,
                ),
              ),
              const Spacer(),
              hasFilters
                  ? GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() {
                          _selectedCategory = kCatAll;
                          _selectedLetter = 'ALL';
                          _searchController.clear();
                        });
                        if (_dictScrollController.hasClients) {
                          _dictScrollController.jumpTo(0);
                        }
                      },
                      child: const Text(
                        'Reset Filters',
                        style: TextStyle(
                          color: kPrimaryLight,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
        ),
        Expanded(
          child: items.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            kSurfaceElevated.withOpacity(0.65),
                            kSurface.withOpacity(0.95),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: kBorder),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: kPrimary.withOpacity(0.16),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.search_off_rounded,
                              color: kPrimaryLight,
                              size: 32,
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'No Matching Aviation Terms',
                            style: TextStyle(
                              color: kTextPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Try clearing the letter or category filter to search all 1,241 pilot terms.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: kTextSecondary,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : ListView.builder(
                  controller: _dictScrollController,
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 16),
                  itemCount: items.length,
                  itemBuilder: (BuildContext context, int index) {
                    return _buildTermCard(items[index], false);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildCategoriesTab() {
    final List<String> studyCats = [
      kCatSystems,
      kCatNav,
      kCatPerf,
      kCatOps,
    ];

    final pool = _getFlashcardPool();
    final Map<String, String> flashItem = pool.isNotEmpty
        ? pool[_flashcardIndex % pool.length]
        : {
            'acronym': 'ECAM',
            'meaning': 'Electronic Centralized Aircraft Monitoring',
            'category': kCatSystems,
          };
    final flashAcr = flashItem['acronym'] ?? '';
    final flashSaved = widget.savedAcronyms.contains(flashAcr);
    final flashColor = _getCategoryColor(flashItem['category'] ?? '');

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                color: kPrimaryLight,
                size: 16,
              ),
              const SizedBox(width: 6),
              const Text(
                'PILOT STUDY FLASHCARD',
                style: TextStyle(
                  color: kTextSecondary,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: _nextFlashcard,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        kPrimary.withOpacity(0.24),
                        kSurface,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: kPrimary.withOpacity(0.45)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.shuffle_rounded,
                        color: kPrimaryLight,
                        size: 14,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Random',
                        style: TextStyle(
                          color: kTextPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 30,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (BuildContext context, int index) {
                final cat = _categories[index];
                final selected = _flashcardCategory == cat;
                final accent = _getCategoryColor(cat);
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() {
                        _flashcardCategory = cat;
                        _flashcardIndex = 0;
                        _flashcardRevealed = false;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected
                            ? accent.withOpacity(0.2)
                            : kSurface.withOpacity(0.65),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected ? accent : kBorder,
                        ),
                      ),
                      child: Text(
                        _getShortCategory(cat),
                        style: TextStyle(
                          color: selected ? kTextPrimary : kTextSecondary,
                          fontSize: 11,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() {
                _flashcardRevealed = !_flashcardRevealed;
              });
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: _flashcardRevealed
                      ? [const Color(0xFF1A3154), const Color(0xFF0E1A2F)]
                      : [const Color(0xFF14233C), const Color(0xFF0B1324)],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _flashcardRevealed
                      ? kIceBlue.withOpacity(0.6)
                      : kPrimary.withOpacity(0.45),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.32),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: flashColor.withOpacity(0.16),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _getShortCategory(flashItem['category'] ?? ''),
                          style: TextStyle(
                            color: flashColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => _handleToggleSave(flashAcr),
                        child: Icon(
                          flashSaved ? Icons.bookmark : Icons.bookmark_border,
                          color: flashSaved ? kPrimaryLight : kTextSecondary,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    flashAcr,
                    style: const TextStyle(
                      color: kTextPrimary,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      fontFamily: 'monospace',
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _flashcardRevealed
                        ? (flashItem['meaning'] ?? '').replaceAll(' | ', ' • ')
                        : 'Tap card to reveal definition',
                    style: TextStyle(
                      color: _flashcardRevealed ? kIceBlue : kTextSecondary,
                      fontSize: _flashcardRevealed ? 14.5 : 13,
                      height: 1.4,
                      fontWeight: _flashcardRevealed
                          ? FontWeight.w500
                          : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'BROWSE BY CATEGORY',
            style: TextStyle(
              color: kTextSecondary,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.98,
            ),
            itemCount: studyCats.length,
            itemBuilder: (BuildContext context, int index) {
              final cat = studyCats[index];
              final color = _getCategoryColor(cat);
              final count = _countForCategory(cat);

              return GestureDetector(
                onTap: () => _openCategory(cat),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        color.withOpacity(0.16),
                        kSurface.withOpacity(0.96),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: color.withOpacity(0.38),
                      width: 1.1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.24),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              _getCategoryIcon(cat),
                              color: color,
                              size: 20,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: color.withOpacity(0.85),
                            size: 14,
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        _getShortCategory(cat),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: kTextPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _getCategorySubtitle(cat),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: kTextSecondary,
                          fontSize: 11,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.14),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$count terms',
                          style: TextStyle(
                            color: color,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: kSurface.withOpacity(0.7),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: kBorder),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    if (widget.onTermsClick != null) {
                      widget.onTermsClick!();
                    }
                  },
                  child: const Text(
                    'Terms of Use',
                    style: TextStyle(
                      color: kTextSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                Container(width: 1, height: 14, color: kBorder),
                GestureDetector(
                  onTap: () {
                    if (widget.onPrivacyClick != null) {
                      widget.onPrivacyClick!();
                    }
                  },
                  child: const Text(
                    'Privacy Policy',
                    style: TextStyle(
                      color: kTextSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavedTab() {
    final savedItems = _getFilteredSaved();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  kSurfaceElevated.withOpacity(0.75),
                  kSurface.withOpacity(0.95),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: kBorder),
            ),
            child: TextField(
              controller: _savedSearchController,
              style: const TextStyle(color: kTextPrimary, fontSize: 14.5),
              decoration: InputDecoration(
                hintText: 'Search your saved bookmarks...',
                hintStyle: TextStyle(
                  color: kTextSecondary.withOpacity(0.75),
                  fontSize: 13,
                ),
                prefixIcon: const Icon(
                  Icons.bookmark_rounded,
                  color: kPrimaryLight,
                  size: 19,
                ),
                suffixIcon: _savedSearchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.close_rounded,
                          color: kTextSecondary,
                          size: 18,
                        ),
                        onPressed: () {
                          _savedSearchController.clear();
                          FocusScope.of(context).unfocus();
                        },
                      )
                    : const SizedBox.shrink(),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 11,
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
          child: Row(
            children: [
              Text(
                'SAVED BOOKMARKS (${widget.savedAcronyms.length})',
                style: const TextStyle(
                  color: kTextSecondary,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.9,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: widget.savedAcronyms.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: kSurface,
                            shape: BoxShape.circle,
                            border: Border.all(color: kBorder),
                          ),
                          child: const Icon(
                            Icons.bookmark_border_rounded,
                            color: kPrimaryLight,
                            size: 38,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'No Saved Acronyms Yet',
                          style: TextStyle(
                            color: kTextPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Tap the bookmark icon on any term to build your personal quick-review list.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: kTextSecondary,
                            fontSize: 13.5,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : savedItems.isEmpty
                  ? const Center(
                      child: Text(
                        'No saved terms match your search',
                        style: TextStyle(color: kTextSecondary, fontSize: 14),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 2, 16, 16),
                      itemCount: savedItems.length,
                      itemBuilder: (BuildContext context, int index) {
                        return _buildTermCard(savedItems[index], true);
                      },
                    ),
        ),
      ],
    );
  }

  // COMPACT, HIGH-DENSITY PROFESSIONAL TERM CARD (Shows 7-9 items per screen)
  Widget _buildTermCard(Map<String, String> item, bool isSavedScreen) {
    final acr = item['acronym'] ?? '';
    final meaning = item['meaning'] ?? '';
    final cat = item['category'] ?? '';
    final catColor = _getCategoryColor(cat);
    final isSaved = widget.savedAcronyms.contains(acr);

    return GestureDetector(
      onTap: () => _showTermDetails(item),
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              kSurfaceElevated.withOpacity(0.70),
              kSurface.withOpacity(0.95),
            ],
          ),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: kBorder.withOpacity(0.85)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 3,
              height: 34,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: catColor,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          acr,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: catColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            fontFamily: 'monospace',
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                      const SizedBox(width: 7),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1.5,
                        ),
                        decoration: BoxDecoration(
                          color: catColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          _getShortCategory(cat),
                          style: TextStyle(
                            color: catColor.withOpacity(0.95),
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    meaning.replaceAll(' | ', ' • '),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFFE2E8F0),
                      fontSize: 12.5,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () => _copyTerm(item),
                  behavior: HitTestBehavior.opaque,
                  child: const Padding(
                    padding: EdgeInsets.all(6),
                    child: Icon(
                      Icons.copy_rounded,
                      size: 16,
                      color: kTextSecondary,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => _handleToggleSave(acr),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Icon(
                      isSavedScreen
                          ? Icons.delete_outline_rounded
                          : (isSaved ? Icons.bookmark : Icons.bookmark_border),
                      size: 19,
                      color: isSavedScreen
                          ? kTextSecondary
                          : (isSaved ? kPrimaryLight : kTextSecondary),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF070C18),
        border: Border(
          top: BorderSide(color: kBorder.withOpacity(0.85), width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          child: Row(
            children: [
              _buildNavItem(0, Icons.menu_book_rounded, 'Dictionary', 0),
              _buildNavItem(1, Icons.grid_view_rounded, 'Categories', 0),
              _buildNavItem(
                2,
                Icons.bookmark_rounded,
                'Saved',
                widget.savedAcronyms.length,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label, int badge) {
    final selected = _activeTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          FocusScope.of(context).unfocus();
          setState(() {
            _activeTab = index;
          });
        },
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 7),
          decoration: BoxDecoration(
            gradient: selected
                ? LinearGradient(
                    colors: [
                      kPrimary.withOpacity(0.24),
                      kPrimary.withOpacity(0.10),
                    ],
                  )
                : null,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(
              color: selected ? kPrimary.withOpacity(0.5) : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: selected ? kPrimaryLight : kTextSecondary,
                size: 19,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: selected ? kTextPrimary : kTextSecondary,
                  fontSize: 12.5,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
              badge > 0
                  ? Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: kPrimary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$badge',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
