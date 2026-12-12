
global function InitCamoSelectMenu
global function APX_GetCamoImage
global function APX_UpdatePilotSelectedSlotIcons

array<asset> APX_CAMO_IMAGES = [
		$"rui/apx_camo/apx_0193",
		$"rui/apx_camo/apx_0194",
		$"rui/apx_camo/apx_0195",
		$"rui/apx_camo/apx_0196",
		$"rui/apx_camo/apx_0197",
		$"rui/apx_camo/apx_0198",
		$"rui/apx_camo/apx_0199",
		$"rui/apx_camo/apx_0200",
		$"rui/apx_camo/apx_0201",
		$"rui/apx_camo/apx_0202",
		$"rui/apx_camo/apx_0203",
		$"rui/apx_camo/apx_0204",
		$"rui/apx_camo/apx_0205",
		$"rui/apx_camo/apx_0206",
		$"rui/apx_camo/apx_0207",
		$"rui/apx_camo/apx_0208",
		$"rui/apx_camo/apx_0209",
		$"rui/apx_camo/apx_0210",
		$"rui/apx_camo/apx_0211",
		$"rui/apx_camo/apx_0212",
		$"rui/apx_camo/apx_0213",
		$"rui/apx_camo/apx_0214",
		$"rui/apx_camo/apx_0215",
		$"rui/apx_camo/apx_0216",
		$"rui/apx_camo/apx_0217",
		$"rui/apx_camo/apx_0218",
		$"rui/apx_camo/apx_0219",
		$"rui/apx_camo/apx_0220",
		$"rui/apx_camo/apx_0221",
		$"rui/apx_camo/apx_0222",
		$"rui/apx_camo/apx_0223",
		$"rui/apx_camo/apx_0224",
		$"rui/apx_camo/apx_0225",
		$"rui/apx_camo/apx_0226",
		$"rui/apx_camo/apx_0227",
		$"rui/apx_camo/apx_0228",
		$"rui/apx_camo/apx_0229",
		$"rui/apx_camo/apx_0230",
		$"rui/apx_camo/apx_0231",
		$"rui/apx_camo/apx_0232",
		$"rui/apx_camo/apx_0234",
		$"rui/apx_camo/apx_0235",
		$"rui/apx_camo/apx_0236",
		$"rui/apx_camo/apx_0237",
		$"rui/apx_camo/apx_0238",
		$"rui/apx_camo/apx_0239",
		$"rui/apx_camo/apx_0240",
		$"rui/apx_camo/apx_0241",
		$"rui/apx_camo/apx_0242",
		$"rui/apx_camo/apx_0243",
		$"rui/apx_camo/apx_0244",
		$"rui/apx_camo/apx_0245",
		$"rui/apx_camo/apx_0272",
		$"rui/apx_camo/apx_0274",
		$"rui/apx_camo/apx_0279",
		$"rui/apx_camo/apx_0293",
		$"rui/apx_camo/apx_0304",
		$"rui/apx_camo/apx_0441",
		$"rui/apx_camo/apx_0493",
		$"rui/apx_camo/apx_0506",
		$"rui/apx_camo/apx_0532",
		$"rui/apx_camo/apx_0539",
		$"rui/apx_camo/apx_0582",
		$"rui/apx_camo/apx_0586",
		$"rui/apx_camo/apx_0246",
		$"rui/apx_camo/apx_0247",
		$"rui/apx_camo/apx_0248",
		$"rui/apx_camo/apx_0249",
		$"rui/apx_camo/apx_0250",
		$"rui/apx_camo/apx_0251",
		$"rui/apx_camo/apx_0252",
		$"rui/apx_camo/apx_0253",
		$"rui/apx_camo/apx_0254",
		$"rui/apx_camo/apx_0255",
		$"rui/apx_camo/apx_0256",
		$"rui/apx_camo/apx_0257",
		$"rui/apx_camo/apx_0258",
		$"rui/apx_camo/apx_0259",
		$"rui/apx_camo/apx_0260",
		$"rui/apx_camo/apx_0261",
		$"rui/apx_camo/apx_0262",
		$"rui/apx_camo/apx_0263",
		$"rui/apx_camo/apx_0264",
		$"rui/apx_camo/apx_0265",
		$"rui/apx_camo/apx_0266",
		$"rui/apx_camo/apx_0267",
		$"rui/apx_camo/apx_0268",
		$"rui/apx_camo/apx_0269",
		$"rui/apx_camo/apx_0270",
		$"rui/apx_camo/apx_0271",
		$"rui/apx_camo/apx_0273",
		$"rui/apx_camo/apx_0275",
		$"rui/apx_camo/apx_0276",
		$"rui/apx_camo/apx_0277",
		$"rui/apx_camo/apx_0278",
		$"rui/apx_camo/apx_0280",
		$"rui/apx_camo/apx_0281",
		$"rui/apx_camo/apx_0282",
		$"rui/apx_camo/apx_0283",
		$"rui/apx_camo/apx_0284",
		$"rui/apx_camo/apx_0285",
		$"rui/apx_camo/apx_0286",
		$"rui/apx_camo/apx_0287",
		$"rui/apx_camo/apx_0288",
		$"rui/apx_camo/apx_0289",
		$"rui/apx_camo/apx_0290",
		$"rui/apx_camo/apx_0291",
		$"rui/apx_camo/apx_0292",
		$"rui/apx_camo/apx_0294",
		$"rui/apx_camo/apx_0295",
		$"rui/apx_camo/apx_0296",
		$"rui/apx_camo/apx_0297",
		$"rui/apx_camo/apx_0298",
		$"rui/apx_camo/apx_0299",
		$"rui/apx_camo/apx_0300",
		$"rui/apx_camo/apx_0301",
		$"rui/apx_camo/apx_0302",
		$"rui/apx_camo/apx_0303",
		$"rui/apx_camo/apx_0305",
		$"rui/apx_camo/apx_0306",
		$"rui/apx_camo/apx_0307",
		$"rui/apx_camo/apx_0308",
		$"rui/apx_camo/apx_0309",
		$"rui/apx_camo/apx_0310",
		$"rui/apx_camo/apx_0311",
		$"rui/apx_camo/apx_0312",
		$"rui/apx_camo/apx_0313",
		$"rui/apx_camo/apx_0314",
		$"rui/apx_camo/apx_0315",
		$"rui/apx_camo/apx_0316",
		$"rui/apx_camo/apx_0317",
		$"rui/apx_camo/apx_0318",
		$"rui/apx_camo/apx_0319",
		$"rui/apx_camo/apx_0320",
		$"rui/apx_camo/apx_0321",
		$"rui/apx_camo/apx_0322",
		$"rui/apx_camo/apx_0323",
		$"rui/apx_camo/apx_0324",
		$"rui/apx_camo/apx_0325",
		$"rui/apx_camo/apx_0327",
		$"rui/apx_camo/apx_0328",
		$"rui/apx_camo/apx_0329",
		$"rui/apx_camo/apx_0330",
		$"rui/apx_camo/apx_0331",
		$"rui/apx_camo/apx_0332",
		$"rui/apx_camo/apx_0333",
		$"rui/apx_camo/apx_0334",
		$"rui/apx_camo/apx_0335",
		$"rui/apx_camo/apx_0336",
		$"rui/apx_camo/apx_0337",
		$"rui/apx_camo/apx_0338",
		$"rui/apx_camo/apx_0339",
		$"rui/apx_camo/apx_0340",
		$"rui/apx_camo/apx_0341",
		$"rui/apx_camo/apx_0342",
		$"rui/apx_camo/apx_0343",
		$"rui/apx_camo/apx_0344",
		$"rui/apx_camo/apx_0345",
		$"rui/apx_camo/apx_0346",
		$"rui/apx_camo/apx_0347",
		$"rui/apx_camo/apx_0348",
		$"rui/apx_camo/apx_0349",
		$"rui/apx_camo/apx_0350",
		$"rui/apx_camo/apx_0351",
		$"rui/apx_camo/apx_0352",
		$"rui/apx_camo/apx_0353",
		$"rui/apx_camo/apx_0354",
		$"rui/apx_camo/apx_0355",
		$"rui/apx_camo/apx_0356",
		$"rui/apx_camo/apx_0357",
		$"rui/apx_camo/apx_0358",
		$"rui/apx_camo/apx_0359",
		$"rui/apx_camo/apx_0360",
		$"rui/apx_camo/apx_0361",
		$"rui/apx_camo/apx_0362",
		$"rui/apx_camo/apx_0363",
		$"rui/apx_camo/apx_0364",
		$"rui/apx_camo/apx_0365",
		$"rui/apx_camo/apx_0366",
		$"rui/apx_camo/apx_0367",
		$"rui/apx_camo/apx_0368",
		$"rui/apx_camo/apx_0369",
		$"rui/apx_camo/apx_0370",
		$"rui/apx_camo/apx_0372",
		$"rui/apx_camo/apx_0373",
		$"rui/apx_camo/apx_0374",
		$"rui/apx_camo/apx_0375",
		$"rui/apx_camo/apx_0376",
		$"rui/apx_camo/apx_0377",
		$"rui/apx_camo/apx_0378",
		$"rui/apx_camo/apx_0379",
		$"rui/apx_camo/apx_0380",
		$"rui/apx_camo/apx_0381",
		$"rui/apx_camo/apx_0382",
		$"rui/apx_camo/apx_0383",
		$"rui/apx_camo/apx_0384",
		$"rui/apx_camo/apx_0385",
		$"rui/apx_camo/apx_0386",
		$"rui/apx_camo/apx_0387",
		$"rui/apx_camo/apx_0388",
		$"rui/apx_camo/apx_0389",
		$"rui/apx_camo/apx_0390",
		$"rui/apx_camo/apx_0391",
		$"rui/apx_camo/apx_0392",
		$"rui/apx_camo/apx_0393",
		$"rui/apx_camo/apx_0394",
		$"rui/apx_camo/apx_0395",
		$"rui/apx_camo/apx_0396",
		$"rui/apx_camo/apx_0397",
		$"rui/apx_camo/apx_0398",
		$"rui/apx_camo/apx_0399",
		$"rui/apx_camo/apx_0400",
		$"rui/apx_camo/apx_0401",
		$"rui/apx_camo/apx_0402",
		$"rui/apx_camo/apx_0403",
		$"rui/apx_camo/apx_0404",
		$"rui/apx_camo/apx_0405",
		$"rui/apx_camo/apx_0406",
		$"rui/apx_camo/apx_0407",
		$"rui/apx_camo/apx_0408",
		$"rui/apx_camo/apx_0409",
		$"rui/apx_camo/apx_0410",
		$"rui/apx_camo/apx_0411",
		$"rui/apx_camo/apx_0412",
		$"rui/apx_camo/apx_0413",
		$"rui/apx_camo/apx_0414",
		$"rui/apx_camo/apx_0415",
		$"rui/apx_camo/apx_0416",
		$"rui/apx_camo/apx_0417",
		$"rui/apx_camo/apx_0418",
		$"rui/apx_camo/apx_0419",
		$"rui/apx_camo/apx_0420",
		$"rui/apx_camo/apx_0421",
		$"rui/apx_camo/apx_0422",
		$"rui/apx_camo/apx_0423",
		$"rui/apx_camo/apx_0424",
		$"rui/apx_camo/apx_0425",
		$"rui/apx_camo/apx_0426",
		$"rui/apx_camo/apx_0427",
		$"rui/apx_camo/apx_0428",
		$"rui/apx_camo/apx_0429",
		$"rui/apx_camo/apx_0430",
		$"rui/apx_camo/apx_0431",
		$"rui/apx_camo/apx_0432",
		$"rui/apx_camo/apx_0433",
		$"rui/apx_camo/apx_0434",
		$"rui/apx_camo/apx_0435",
		$"rui/apx_camo/apx_0436",
		$"rui/apx_camo/apx_0437",
		$"rui/apx_camo/apx_0438",
		$"rui/apx_camo/apx_0439",
		$"rui/apx_camo/apx_0440",
		$"rui/apx_camo/apx_0442",
		$"rui/apx_camo/apx_0443",
		$"rui/apx_camo/apx_0444",
		$"rui/apx_camo/apx_0445",
		$"rui/apx_camo/apx_0446",
		$"rui/apx_camo/apx_0447",
		$"rui/apx_camo/apx_0448",
		$"rui/apx_camo/apx_0449",
		$"rui/apx_camo/apx_0450",
		$"rui/apx_camo/apx_0451",
		$"rui/apx_camo/apx_0452",
		$"rui/apx_camo/apx_0453",
		$"rui/apx_camo/apx_0454",
		$"rui/apx_camo/apx_0455",
		$"rui/apx_camo/apx_0456",
		$"rui/apx_camo/apx_0457",
		$"rui/apx_camo/apx_0458",
		$"rui/apx_camo/apx_0459",
		$"rui/apx_camo/apx_0460",
		$"rui/apx_camo/apx_0461",
		$"rui/apx_camo/apx_0462",
		$"rui/apx_camo/apx_0463",
		$"rui/apx_camo/apx_0464",
		$"rui/apx_camo/apx_0465",
		$"rui/apx_camo/apx_0466",
		$"rui/apx_camo/apx_0467",
		$"rui/apx_camo/apx_0468",
		$"rui/apx_camo/apx_0469",
		$"rui/apx_camo/apx_0470",
		$"rui/apx_camo/apx_0471",
		$"rui/apx_camo/apx_0472",
		$"rui/apx_camo/apx_0473",
		$"rui/apx_camo/apx_0474",
		$"rui/apx_camo/apx_0475",
		$"rui/apx_camo/apx_0476",
		$"rui/apx_camo/apx_0477",
		$"rui/apx_camo/apx_0478",
		$"rui/apx_camo/apx_0479",
		$"rui/apx_camo/apx_0480",
		$"rui/apx_camo/apx_0481",
		$"rui/apx_camo/apx_0482",
		$"rui/apx_camo/apx_0483",
		$"rui/apx_camo/apx_0484",
		$"rui/apx_camo/apx_0485",
		$"rui/apx_camo/apx_0486",
		$"rui/apx_camo/apx_0487",
		$"rui/apx_camo/apx_0488",
		$"rui/apx_camo/apx_0489",
		$"rui/apx_camo/apx_0490",
		$"rui/apx_camo/apx_0491",
		$"rui/apx_camo/apx_0492",
		$"rui/apx_camo/apx_0494",
		$"rui/apx_camo/apx_0495",
		$"rui/apx_camo/apx_0496",
		$"rui/apx_camo/apx_0497",
		$"rui/apx_camo/apx_0498",
		$"rui/apx_camo/apx_0499",
		$"rui/apx_camo/apx_0500",
		$"rui/apx_camo/apx_0501",
		$"rui/apx_camo/apx_0502",
		$"rui/apx_camo/apx_0503",
		$"rui/apx_camo/apx_0504",
		$"rui/apx_camo/apx_0505",
		$"rui/apx_camo/apx_0507",
		$"rui/apx_camo/apx_0508",
		$"rui/apx_camo/apx_0509",
		$"rui/apx_camo/apx_0510",
		$"rui/apx_camo/apx_0511",
		$"rui/apx_camo/apx_0512",
		$"rui/apx_camo/apx_0513",
		$"rui/apx_camo/apx_0514",
		$"rui/apx_camo/apx_0515",
		$"rui/apx_camo/apx_0516",
		$"rui/apx_camo/apx_0517",
		$"rui/apx_camo/apx_0518",
		$"rui/apx_camo/apx_0519",
		$"rui/apx_camo/apx_0520",
		$"rui/apx_camo/apx_0521",
		$"rui/apx_camo/apx_0522",
		$"rui/apx_camo/apx_0523",
		$"rui/apx_camo/apx_0524",
		$"rui/apx_camo/apx_0525",
		$"rui/apx_camo/apx_0526",
		$"rui/apx_camo/apx_0527",
		$"rui/apx_camo/apx_0528",
		$"rui/apx_camo/apx_0529",
		$"rui/apx_camo/apx_0530",
		$"rui/apx_camo/apx_0531",
		$"rui/apx_camo/apx_0533",
		$"rui/apx_camo/apx_0534",
		$"rui/apx_camo/apx_0535",
		$"rui/apx_camo/apx_0536",
		$"rui/apx_camo/apx_0537",
		$"rui/apx_camo/apx_0538",
		$"rui/apx_camo/apx_0540",
		$"rui/apx_camo/apx_0541",
		$"rui/apx_camo/apx_0542",
		$"rui/apx_camo/apx_0543",
		$"rui/apx_camo/apx_0544",
		$"rui/apx_camo/apx_0545",
		$"rui/apx_camo/apx_0546",
		$"rui/apx_camo/apx_0547",
		$"rui/apx_camo/apx_0548",
		$"rui/apx_camo/apx_0549",
		$"rui/apx_camo/apx_0550",
		$"rui/apx_camo/apx_0551",
		$"rui/apx_camo/apx_0552",
		$"rui/apx_camo/apx_0553",
		$"rui/apx_camo/apx_0554",
		$"rui/apx_camo/apx_0555",
		$"rui/apx_camo/apx_0556",
		$"rui/apx_camo/apx_0557",
		$"rui/apx_camo/apx_0558",
		$"rui/apx_camo/apx_0559",
		$"rui/apx_camo/apx_0560",
		$"rui/apx_camo/apx_0561",
		$"rui/apx_camo/apx_0562",
		$"rui/apx_camo/apx_0563",
		$"rui/apx_camo/apx_0564",
		$"rui/apx_camo/apx_0565",
		$"rui/apx_camo/apx_0566",
		$"rui/apx_camo/apx_0567",
		$"rui/apx_camo/apx_0568",
		$"rui/apx_camo/apx_0569",
		$"rui/apx_camo/apx_0570",
		$"rui/apx_camo/apx_0571",
		$"rui/apx_camo/apx_0572",
		$"rui/apx_camo/apx_0573",
		$"rui/apx_camo/apx_0574",
		$"rui/apx_camo/apx_0575",
		$"rui/apx_camo/apx_0576",
		$"rui/apx_camo/apx_0577",
		$"rui/apx_camo/apx_0578",
		$"rui/apx_camo/apx_0579",
		$"rui/apx_camo/apx_0580",
		$"rui/apx_camo/apx_0581",
		$"rui/apx_camo/apx_0583",
		$"rui/apx_camo/apx_0584",
		$"rui/apx_camo/apx_0585",
		$"rui/apx_camo/apx_0587",
		$"rui/apx_camo/apx_0588",
		$"rui/apx_camo/apx_0589",
		$"rui/apx_camo/apx_0590",
		$"rui/apx_camo/apx_0591",
		$"rui/apx_camo/apx_0592",
		$"rui/apx_camo/apx_0593",
		$"rui/apx_camo/apx_0594",
		$"rui/apx_camo/apx_0595",
		$"rui/apx_camo/apx_0596",
		$"rui/apx_camo/apx_0597",
		$"rui/apx_camo/apx_0598",
		$"rui/apx_camo/apx_0599",
		$"rui/apx_camo/apx_0600",
		$"rui/apx_camo/apx_0601",
		$"rui/apx_camo/apx_0602",
		$"rui/apx_camo/apx_0603",
		$"rui/apx_camo/apx_0604",
		$"rui/apx_camo/apx_0605",
		$"rui/apx_camo/apx_0606",
		$"rui/apx_camo/apx_0607",
		$"rui/apx_camo/apx_0608",
		$"rui/apx_camo/apx_0609",
		$"rui/apx_camo/apx_0610",
		$"rui/apx_camo/apx_0611",
		$"rui/apx_camo/apx_0612",
		$"rui/apx_camo/apx_0613",
		$"rui/apx_camo/apx_0614",
		$"rui/apx_camo/apx_0615",
		$"rui/apx_camo/apx_0616",
		$"rui/apx_camo/apx_0617",
		$"rui/apx_camo/apx_0618",
		$"rui/apx_camo/apx_0619",
		$"rui/apx_camo/apx_0620",
		$"rui/apx_camo/apx_0621",
		$"rui/apx_camo/apx_0622",
		$"rui/apx_camo/apx_0623",
		$"rui/apx_camo/apx_0624",
		$"rui/apx_camo/apx_0625",
		$"rui/apx_camo/apx_0626",
		$"rui/apx_camo/apx_0627",
		$"rui/apx_camo/apx_0628",
		$"rui/apx_camo/apx_0629",
		$"rui/apx_camo/apx_0630",
		$"rui/apx_camo/apx_0632",
		$"rui/apx_camo/apx_0633",
		$"rui/apx_camo/apx_0634",
		$"rui/apx_camo/apx_0635",
		$"rui/apx_camo/apx_0636",
		$"rui/apx_camo/apx_0637",
		$"rui/apx_camo/apx_0638",
		$"rui/apx_camo/apx_0639",
		$"rui/apx_camo/apx_0640",
		$"rui/apx_camo/apx_0641",
		$"rui/apx_camo/apx_0642",
		$"rui/apx_camo/apx_0643",
		$"rui/apx_camo/apx_0644",
		$"rui/apx_camo/apx_0645",
		$"rui/apx_camo/apx_0646",
		$"rui/apx_camo/apx_0647",
		$"rui/apx_camo/apx_0648",
]

// Logical indices select atlas icons, never the engine's temporary bank rows.
asset function APX_GetCamoImage( int logical )
{
	int catalogIndex = logical - 200
	if ( catalogIndex < 0 || catalogIndex >= APX_CAMO_IMAGES.len() )
		return $"rui/menu/common/appearance_button_swatch"
	return APX_CAMO_IMAGES[catalogIndex]
}

// Slot swatches follow the same local archives as the model previews. Stock
// persistence is left untouched when a selected cosmetic is client-side.
asset function APX_PilotWeaponLocalSlotImage( string weaponRef, int loadoutIndex )
{
	int localCamo = APX_GetLocalCamo( weaponRef, loadoutIndex )
	if ( localCamo >= 200 )
		return APX_GetCamoImage( localCamo )

	int localSkin = UU_GetLocalSkin( weaponRef, loadoutIndex )
	if ( localSkin >= 2 )
	{
		string skinRef = GetSkinRefFromWeaponRefAndPersistenceValue( weaponRef, localSkin )
		if ( !IsRefValid( skinRef ) )
		{
			UU_RegisterHiddenSkins()
			skinRef = GetSkinRefFromWeaponRefAndPersistenceValue( weaponRef, localSkin )
		}
		if ( IsRefValid( skinRef ) )
			return GetItemImage( skinRef )
	}
	return $""
}

// Run after the shared panel renderer so other UI mods retain their labels and
// stock swatches. Only an actual local cosmetic replaces an existing image.
void function APX_UpdatePilotSelectedSlotIcons( var loadoutPanel, PilotLoadoutDef loadout, int loadoutIndex )
{
	if ( loadoutIndex < 0 || loadoutIndex >= GetAllCachedPilotLoadouts().len() )
		return
	printt( "[APX_SWATCH] pilot", "slot=" + loadoutIndex )
	int localBodyCamo = APX_GetLocalCamo( "pilot_body", loadoutIndex )
	if ( localBodyCamo >= 200 )
		RuiSetImage( Hud_GetRui( Hud_GetChild( loadoutPanel, "ButtonPilotCamo" ) ), "camoImage", APX_GetCamoImage( localBodyCamo ) )
	asset primaryImage = APX_PilotWeaponLocalSlotImage( loadout.primary, loadoutIndex )
	if ( primaryImage != $"" )
		RuiSetImage( Hud_GetRui( Hud_GetChild( loadoutPanel, "ButtonPrimarySkin" ) ), "camoImage", primaryImage )
	asset secondaryImage = APX_PilotWeaponLocalSlotImage( loadout.secondary, loadoutIndex )
	if ( secondaryImage != $"" )
		RuiSetImage( Hud_GetRui( Hud_GetChild( loadoutPanel, "ButtonSecondarySkin" ) ), "camoImage", secondaryImage )
	asset weapon3Image = APX_PilotWeaponLocalSlotImage( loadout.weapon3, loadoutIndex )
	if ( weapon3Image != $"" )
		RuiSetImage( Hud_GetRui( Hud_GetChild( loadoutPanel, "ButtonWeapon3Skin" ) ), "camoImage", weapon3Image )
}

struct
{
	var menu
	var menuTitle
	GridMenuData gridData
	var name
	var leftShoulder
	var rightShoulder

	ItemDisplayData& focusDisplayData

	int itemsPerPage
	array<ItemDisplayData> skinItemData
	array<string> skinPageNames
	bool apexAssetsReady = false
} file

void function InitCamoSelectMenu()
{
	ShCamoSkin_Init()

	var menu = GetMenu( "CamoSelectMenu" )
	file.menu = menu

	file.menuTitle = Hud_GetChild( menu, "MenuTitle" )
	file.name = Hud_GetChild( menu, "Name" )
	var panel = Hud_GetChild( file.menu, "GridPanel" )
	var pagerPanel = Hud_GetChild( panel, "PagerPanel" )
	file.leftShoulder = Hud_GetChild( pagerPanel, "LeftShoulder" )
	file.rightShoulder = Hud_GetChild( pagerPanel, "RightShoulder" )

	AddMenuEventHandler( menu, eUIEvent.MENU_OPEN, OnCamoSelectMenu_Open )
	AddMenuEventHandler( menu, eUIEvent.MENU_CLOSE, OnCamoSelectMenu_Close )
	AddMenuEventHandler( menu, eUIEvent.MENU_NAVIGATE_BACK, OnCamoSelectMenu_NavigateBack )
	SetMenuThinkFunc( menu, CamoMenu_Think )

	AddMenuFooterOption( menu, BUTTON_A, "#A_BUTTON_SELECT" )
	AddMenuFooterOption( menu, BUTTON_B, "#B_BUTTON_BACK", "#BACK" )
}

const int NUM_GRID_ROWS = 4
const int NUM_GRID_COLS = 5
const int NUM_GRID_PER_PAGE = NUM_GRID_ROWS * NUM_GRID_COLS

void function InitCamoForRefs( array<ItemDisplayData> itemDisplayDataList )
{
	Hud_SetY( file.leftShoulder, GetContentScaleFactor( GetMenu( "MainMenu" ) )[1] * -30 )
	Hud_SetY( file.rightShoulder, GetContentScaleFactor( GetMenu( "MainMenu" ) )[1] * -30 )

	file.gridData.rows = NUM_GRID_ROWS
	file.gridData.columns = NUM_GRID_COLS
	file.gridData.numElements = itemDisplayDataList.len()
	file.gridData.paddingVert = 6
	file.gridData.paddingHorz = 6
	file.gridData.pageType = eGridPageType.HORIZONTAL
	file.gridData.panelLeftPadding = 64
	file.gridData.panelRightPadding = 64
	file.gridData.panelBottomPadding = 64

	Grid_AutoTileSettings( file.menu, file.gridData )

	file.gridData.initCallback = CamoButton_Init
	file.gridData.getFocusCallback = CamoButton_GetFocus
	file.gridData.loseFocusCallback = CamoButton_LoseFocus
	file.gridData.clickCallback = CamoButton_Activate
	file.gridData.pageNameCallback = CamoButton_GetPageName

	file.skinPageNames = []
	table< string, int > categoryPageCounts

	array<string> basePageNames = []
	string lastPageName
	for ( int skinIndex = 0; skinIndex < itemDisplayDataList.len(); skinIndex += NUM_GRID_PER_PAGE )
	{
		ItemDisplayData displayData = itemDisplayDataList[skinIndex]
		string pageName
		if ( APX_IsCamoDisplayData( displayData ) )
		{
			pageName = "APEX CAMOS"
		}
		else if ( displayData.itemType == eItemTypes.TITAN_WARPAINT )
		{
			pageName = "#ITEM_TYPE_TITAN_WARPAINT"
		}
		else if ( displayData.itemType == eItemTypes.WEAPON_SKIN )
		{
			pageName = "#ITEM_TYPE_WEAPON_SKIN"
		}
		else if ( !("categoryId" in displayData.i ) )
		{
			pageName = lastPageName
		}
		else
		{
			int categoryId = expect int( displayData.i.categoryId )
			pageName = "#MENU_TITAN_CAMO_CATEGORY_" + categoryId
		}

		if ( !(pageName in categoryPageCounts) )
			categoryPageCounts[pageName] <- 0

		categoryPageCounts[pageName]++

		basePageNames.append( pageName )
		lastPageName = pageName
	}

	//int categoryIndex = 0
	//string lastPageName

	for ( int pageIndex = 0; pageIndex < basePageNames.len(); pageIndex++ )
	{
		string pageName = basePageNames[pageIndex]

		file.skinPageNames.append( pageName )
		/*
		if ( lastPageName != pageName )
			categoryIndex = 0

		if ( categoryPageCounts[pageName] > 1 )
		{
			categoryIndex++
			file.skinPageNames.append( pageName + " " + categoryIndex )
		}
		else
		{
			file.skinPageNames.append( pageName )
		}

		lastPageName = pageName
		*/
	}

	GridMenuInit( file.menu, file.gridData )
	Grid_RegisterPageNavInputs( file.menu )
}


array<ItemDisplayData> function GetCamoItemRefs( int itemType, string parentRef = "" )
{
	array<ItemDisplayData> allCamoData = GetVisibleItemsOfTypeWithoutEntitlements( GetUIPlayer(), itemType, parentRef )
	table< int, array<ItemDisplayData> > categorizedCamoData = {}

	foreach ( displayData in allCamoData )
	{
		int categoryId = expect int( displayData.i.categoryId )
		if ( !(categoryId in categorizedCamoData) )
			categorizedCamoData[categoryId] <- []

		categorizedCamoData[categoryId].append( displayData )
	}

	array<ItemDisplayData> pagedCamoData = []
	foreach ( categoryId, array<ItemDisplayData> categoryCamoList in categorizedCamoData )
	{
		foreach ( displayData in categoryCamoList )
		{
			pagedCamoData.append( displayData )
		}

		// pad out the remainder of the page
		while ( pagedCamoData.len() % NUM_GRID_PER_PAGE )
		{
			ItemDisplayData displayData
			pagedCamoData.append( displayData )
		}
	}

	return pagedCamoData
}

void function OnCamoSelectMenu_Open()
{
	UU_RegisterHiddenSkins()

	//if ( uiGlobal.editingLoadoutType == "titan" && uiGlobal.editingLoadoutProperty == "camoIndex" )
		file.gridData.useCategories = true
	//else
	//	file.gridData.useCategories = false

	file.gridData.currentPage = 0

	if ( uiGlobal.editingLoadoutIndex == -1 )
		return

	var panel = GetMenuChild( file.menu, "GridPanel" )

	if ( uiGlobal.editingLoadoutType == "titan" )
	{
		TitanLoadoutDef loadout = GetCachedTitanLoadout( uiGlobal.editingLoadoutIndex )

		if ( uiGlobal.editingLoadoutProperty == "camoIndex" || uiGlobal.editingLoadoutProperty == "primeCamoIndex"  )
		{
			Hud_SetText( file.menuTitle, "#ITEM_TYPE_CAMO_SKIN_TITAN" )
			UI_SetPresentationType( ePresentationType.TITAN_SKIN_EDIT )

			file.skinItemData = []

			if ( !IsTitanLoadoutPrime( loadout ) ) //warpaints are not usable for prime titans
			{
				//array<ItemDisplayData> titanSkins = GetVisibleItemsOfType( eItemTypes.TITAN_WARPAINT, loadout.titanClass, false )
				array<ItemDisplayData> titanSkins = GetVisibleItemsOfTypeWithoutEntitlements( GetUIPlayer(), eItemTypes.TITAN_WARPAINT, loadout.titanClass )
				file.skinItemData.extend( titanSkins )

				int numPages = (titanSkins.len() / NUM_GRID_PER_PAGE)
				if ( titanSkins.len() % NUM_GRID_PER_PAGE > 0 )
					numPages += 1
				while ( file.skinItemData.len() < numPages*NUM_GRID_PER_PAGE )
				{
					ItemDisplayData displayData
					file.skinItemData.append( displayData )
				}
			}

			array<ItemDisplayData> titanCamos = GetCamoItemRefs( eItemTypes.CAMO_SKIN_TITAN, loadout.titanClass )

			file.skinItemData.extend( titanCamos )
			int numPages = (file.skinItemData.len() / NUM_GRID_PER_PAGE)
			if ( file.skinItemData.len() % NUM_GRID_PER_PAGE > 0 )
				numPages += 1
			while ( file.skinItemData.len() < numPages*NUM_GRID_PER_PAGE )
			{
				ItemDisplayData displayData
				file.skinItemData.append( displayData )
			}
			APX_AppendCamoPages( file.skinItemData, APX_MenuTarget() )
		}
		else if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" )
		{
			Hud_SetText( file.menuTitle, "#ITEM_TYPE_CAMO_SKIN" )
			UI_SetPresentationType( ePresentationType.TITAN_WEAPON )

			file.skinItemData = GetCamoItemRefs( eItemTypes.CAMO_SKIN, loadout.titanClass )
			APX_AppendCamoPages( file.skinItemData, "titan_weapon" )
		}
		else
		{
			Assert( false )
		}
	}
	else if ( uiGlobal.editingLoadoutType == "pilot" )
	{
		PilotLoadoutDef loadout = GetCachedPilotLoadout( uiGlobal.editingLoadoutIndex )

		if ( uiGlobal.editingLoadoutProperty == "camoIndex" )
		{
			Hud_SetText( file.menuTitle, "#ITEM_TYPE_CAMO_SKIN_PILOT" )
			UI_SetPresentationType( ePresentationType.PILOT_CHARACTER )

			file.skinItemData = GetCamoItemRefs( eItemTypes.CAMO_SKIN_PILOT )//GetVisibleItemsOfType( eItemTypes.CAMO_SKIN_PILOT )
			APX_AppendCamoPages( file.skinItemData, "pilot_body" )
		}
		else if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" )
		{
			Hud_SetText( file.menuTitle, "#ITEM_TYPE_CAMO_SKIN" )
			UI_SetPresentationType( ePresentationType.PILOT_WEAPON )

			file.skinItemData = []
			//int numPages = (file.skinItemData.len() / NUM_GRID_PER_PAGE)
			//if ( file.skinItemData.len() % NUM_GRID_PER_PAGE > 0 )
			//	numPages += 1
			//while ( file.skinItemData.len() < numPages*NUM_GRID_PER_PAGE )
			//{
			//	ItemDisplayData displayData
			//	file.skinItemData.append( displayData )
			//}

			file.skinItemData.extend( GetCamoItemRefs( eItemTypes.CAMO_SKIN, loadout.primary ) )
			file.skinItemData.extend( GetVisibleItemsOfTypeWithoutEntitlements( GetUIPlayer(), eItemTypes.WEAPON_SKIN, loadout.primary ) )
			APX_AppendCamoPages( file.skinItemData, loadout.primary )
		}
		else if ( uiGlobal.editingLoadoutProperty == "secondaryCamoIndex" )
		{
			Hud_SetText( file.menuTitle, "#ITEM_TYPE_CAMO_SKIN" )
			UI_SetPresentationType( ePresentationType.PILOT_WEAPON )

			file.skinItemData = []
			//int numPages = (file.skinItemData.len() / NUM_GRID_PER_PAGE)
			//if ( file.skinItemData.len() % NUM_GRID_PER_PAGE > 0 )
			//	numPages += 1
			//while ( file.skinItemData.len() < numPages*NUM_GRID_PER_PAGE )
			//{
			//	ItemDisplayData displayData
			//	file.skinItemData.append( displayData )
			//}

			file.skinItemData.extend( GetCamoItemRefs( eItemTypes.CAMO_SKIN, loadout.secondary ) )
			file.skinItemData.extend( GetVisibleItemsOfTypeWithoutEntitlements( GetUIPlayer(), eItemTypes.WEAPON_SKIN, loadout.secondary ) )
			APX_AppendCamoPages( file.skinItemData, loadout.secondary )
		}
		else if ( uiGlobal.editingLoadoutProperty == "weapon3CamoIndex" )
		{
			Hud_SetText( file.menuTitle, "#ITEM_TYPE_CAMO_SKIN" )
			UI_SetPresentationType( ePresentationType.PILOT_WEAPON )

			file.skinItemData = []
			//int numPages = (file.skinItemData.len() / NUM_GRID_PER_PAGE)
			//if ( file.skinItemData.len() % NUM_GRID_PER_PAGE > 0 )
			//	numPages += 1
			//while ( file.skinItemData.len() < numPages*NUM_GRID_PER_PAGE )
			//{
			//	ItemDisplayData displayData
			//	file.skinItemData.append( displayData )
			//}

			file.skinItemData.extend( GetCamoItemRefs( eItemTypes.CAMO_SKIN, loadout.weapon3 ) )
			file.skinItemData.extend( GetVisibleItemsOfTypeWithoutEntitlements( GetUIPlayer(), eItemTypes.WEAPON_SKIN, loadout.weapon3 ) )
			APX_AppendCamoPages( file.skinItemData, loadout.weapon3 )
		}
		else
		{
			Assert( false )
		}
	}

	InitCamoForRefs( file.skinItemData )

	Grid_InitPage( file.menu, file.gridData )
	file.apexAssetsReady = APX_IsAvailable()

	Hud_SetFocused( Grid_GetButtonForElementNumber( file.menu, 0 ) )

	RefreshCreditsAvailable()
}

void function CamoMenu_Think()
{
	bool ready = APX_IsAvailable()
	if ( ready != file.apexAssetsReady )
	{
		file.apexAssetsReady = ready
		// Refresh only the active tiles. The public grid API preserves page/focus.
		foreach ( int elemNum, var button in Grid_GetActivePageButtons( file.menu ) )
			CamoButton_Init( button, elemNum )
		if ( APX_IsCamoDisplayData( file.focusDisplayData ) )
		{
			if ( ready )
				APX_PreviewMenuCamo( expect int( file.focusDisplayData.i.apxCamoIndex ) )
			else
				APX_ClearMenuPreview()
		}
	}
	UpdateCamoUnlockDetailPanel()
}

void function OnCamoSelectMenu_Close()
{
	Grid_DeregisterPageNavInputs( file.menu )

	entity player = GetUIPlayer()
	if ( !IsValid( player ) )
		return

	foreach ( displayData in file.skinItemData )
	{
		if ( displayData.ref == "" || APX_IsCamoDisplayData( displayData ) )
			continue

		if ( IsItemNew( player, displayData.ref, displayData.parentRef ) )
			ClearNewStatus( null, displayData.ref, displayData.parentRef )
	}
}

void function OnCamoSelectMenu_NavigateBack()
{
	if ( uiGlobal.editingLoadoutType == "titan" )
	{
		if ( uiGlobal.editingLoadoutProperty == "camoIndex" || uiGlobal.editingLoadoutProperty == "primeCamoIndex" )
			RunMenuClientFunction( "ClearTitanCamoPreview" )
		else if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" )
			RunMenuClientFunction( "ClearAllTitanPreview" )
		else
			Assert( false )
	}
	else if ( uiGlobal.editingLoadoutType == "pilot" )
	{
		if ( uiGlobal.editingLoadoutProperty == "camoIndex" || uiGlobal.editingLoadoutProperty == "primaryCamoIndex" || uiGlobal.editingLoadoutProperty == "secondaryCamoIndex" || uiGlobal.editingLoadoutProperty == "weapon3CamoIndex" )
			RunMenuClientFunction( "ClearAllPilotPreview" )
		else
			Assert( false )
	}

	CloseActiveMenu()
}

string function CamoButton_GetPageName( int currentPage, int numPages )
{
	return file.skinPageNames[currentPage]
	/*
	int buttonIndex = Grid_GetFirstPageButtonIndex( file.menu, currentPage )

	ItemDisplayData displayData = file.skinItemData[buttonIndex]
	int itemType = displayData.itemType

	string pageName
	switch ( itemType )
	{
		case eItemTypes.TITAN_WARPAINT:
		pageName = Localize( "#NOSE_ART" )
		break

		case eItemTypes.CAMO_SKIN:
		case eItemTypes.CAMO_SKIN_TITAN:
		case eItemTypes.CAMO_SKIN_PILOT:
			pageName = "" + displayData.i.categoryId
			//if ( file.skinItemData[0].itemType == eItemTypes.TITAN_WARPAINT )
			//	pageName = Localize( "#GRID_TYPE_N_OF_N", Localize( "#CAMO" ), currentPage, numPages - 1 )
			//else
			//	pageName = Localize( "#GRID_TYPE_N_OF_N", Localize( "#CAMO" ), currentPage + 1, numPages )
		break
	}

	return pageName
	*/
}

bool function CamoButton_Init( var button, int elemNum )
{
	var rui = Hud_GetRui( button )

	if ( uiGlobal.editingLoadoutIndex == -1 )
		return false

	ItemDisplayData displayData = file.skinItemData[elemNum]

	if ( displayData.ref == "" )
		return false

	RuiSetImage( rui, "buttonImage", displayData.image )

	if ( APX_IsCamoDisplayData( displayData ) )
	{
		Hud_SetLocked( button, !APX_IsAvailable() )
		Hud_SetNew( button, false )
		RuiSetInt( rui, "cost", 0 )
		RuiSetInt( rui, "creditsAvailable", 0 )
		Hud_SetSelected( button, APX_MenuCamo( displayData.parentRef ) == expect int( displayData.i.apxCamoIndex ) )
		return true
	}

	int itemType = displayData.itemType
	bool isLocked
	if ( IsSubItemType( itemType ) )
	{
		isLocked = IsSubItemLocked( GetLocalClientPlayer(), displayData.ref, displayData.parentRef )
		RefreshButtonCost( button, displayData.ref, displayData.parentRef )
		Hud_SetNew( button, ButtonShouldShowNew( itemType, displayData.ref, displayData.parentRef ) )
	}
	else
	{
		isLocked = IsItemLocked( GetLocalClientPlayer(), displayData.ref )
		RefreshButtonCost( button, displayData.ref )
		Hud_SetNew( button, ButtonShouldShowNew( itemType, displayData.ref ) )
	}

	Hud_SetLocked( button, isLocked )

	int persistentId = GetItemPersistenceId( displayData.ref, displayData.parentRef )
	bool isSelected = false

	if ( uiGlobal.editingLoadoutType == "titan" )
	{
		TitanLoadoutDef loadout = GetCachedTitanLoadout( uiGlobal.editingLoadoutIndex )
		int camoIndex = GetTitanCamoIndexFromLoadoutAndPrimeStatus( loadout )
		if ( uiGlobal.editingLoadoutProperty == "camoIndex" || uiGlobal.editingLoadoutProperty ==  "primeCamoIndex" )
		{
			isSelected = (camoIndex == persistentId) && !isLocked
		}
		else if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" )
		{
			isSelected = loadout.primaryCamoIndex == persistentId
		}
		else
		{
			Assert( false )
		}
	}
	else if ( uiGlobal.editingLoadoutType == "pilot" )
	{
		PilotLoadoutDef loadout = GetCachedPilotLoadout( uiGlobal.editingLoadoutIndex )

		if ( uiGlobal.editingLoadoutProperty == "camoIndex" )
		{
			isSelected = loadout.camoIndex == persistentId
		}
		else if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" )
		{
			isSelected = loadout.primaryCamoIndex == persistentId
		}
		else if ( uiGlobal.editingLoadoutProperty == "secondaryCamoIndex" )
		{
			isSelected = loadout.secondaryCamoIndex == persistentId
		}
		else if ( uiGlobal.editingLoadoutProperty == "weapon3CamoIndex" )
		{
			isSelected = loadout.weapon3CamoIndex == persistentId
		}
		else
		{
			Assert( false )
		}
	}

	// Skin tiles use model-family indices; local choices survive server normalization.
	if ( uiGlobal.editingLoadoutType == "pilot" )
	{
		PilotLoadoutDef selected = GetCachedPilotLoadout( uiGlobal.editingLoadoutIndex )
		string weaponRef = UU_CamoWeaponRef( selected, uiGlobal.editingLoadoutProperty )
		if ( weaponRef != "" )
		{
			int selectedSkin = UU_CamoSkinIndex( selected, uiGlobal.editingLoadoutProperty )
			int localSkin = UU_GetLocalSkin( weaponRef, uiGlobal.editingLoadoutIndex )
			if ( localSkin >= 2 )
				selectedSkin = localSkin
			if ( itemType == eItemTypes.WEAPON_SKIN )
				isSelected = selectedSkin == expect int( displayData.i.skinIndex ) && !isLocked
			else if ( selectedSkin > WEAPON_SKIN_INDEX_CAMO )
				isSelected = false
			if ( APX_GetLocalCamo( weaponRef, uiGlobal.editingLoadoutIndex ) >= 0 )
				isSelected = false
		}
	}

	if ( APX_MenuCamo( APX_MenuTarget() ) >= 0 )
		isSelected = false
	Hud_SetSelected( button, isSelected )

	return true
}

void function CamoButton_GetFocus( var button, int elemNum )
{
	if ( uiGlobal.editingLoadoutIndex == -1 )
		return

	ItemDisplayData displayData = file.skinItemData[elemNum]

	if ( displayData.ref == "" )
		return

	entity player = GetUIPlayer()
	if ( !player )
		return

	string ref = displayData.ref
	string parentRef = displayData.parentRef
	int itemType = displayData.itemType

	file.focusDisplayData = displayData

	if ( APX_IsCamoDisplayData( displayData ) )
	{
		if ( APX_IsAvailable() )
			APX_PreviewMenuCamo( expect int( displayData.i.apxCamoIndex ) )
		return
	}
	APX_ClearPreviewCamo( APX_MenuPreviewRole() )

	if ( uiGlobal.editingLoadoutType == "titan" )
	{
		TitanLoadoutDef loadout = GetCachedTitanLoadout( uiGlobal.editingLoadoutIndex )

		if ( uiGlobal.editingLoadoutProperty == "camoIndex" || uiGlobal.editingLoadoutProperty == "primeCamoIndex" )
		{
			if ( itemType == eItemTypes.TITAN_WARPAINT )
			{
				RunMenuClientFunction( "PreviewTitanCombinedChange", displayData.i.skinIndex, -1, uiGlobal.editingLoadoutIndex )
			}
			else
			{
				if ( GetItemPersistenceId( ref ) > 0 )
					RunMenuClientFunction( "PreviewTitanCombinedChange", TITAN_SKIN_INDEX_CAMO, GetItemPersistenceId( ref ), uiGlobal.editingLoadoutIndex )
				else
					RunMenuClientFunction( "PreviewTitanCombinedChange", 0, -1, uiGlobal.editingLoadoutIndex )
			}
		}
		else if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" )
		{
			//if ( IsSubItemLocked( player, ref, parentRef ) )
			//	RunMenuClientFunction( "ClearAllTitanPreview" )
			//else
				RunMenuClientFunction( "PreviewTitanWeaponCamoChange", GetItemPersistenceId( ref ) )
		}
		else
		{
			Assert( false )
		}
	}
	else if ( uiGlobal.editingLoadoutType == "pilot" )
	{
		PilotLoadoutDef loadout = GetCachedPilotLoadout( uiGlobal.editingLoadoutIndex )


		if ( uiGlobal.editingLoadoutProperty == "camoIndex" )
		{
			//if ( IsItemLocked( player, ref  ) )
			//	RunMenuClientFunction( "ClearAllPilotPreview" )
			//else
				RunMenuClientFunction( "PreviewPilotCamoChange", GetItemPersistenceId( ref ) )
		}
		else if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" || uiGlobal.editingLoadoutProperty == "secondaryCamoIndex" || uiGlobal.editingLoadoutProperty == "weapon3CamoIndex" )
		{
			if ( itemType == eItemTypes.WEAPON_SKIN )
			{
				RunMenuClientFunction( "PreviewPilotWeaponSkinChange", displayData.i.skinIndex )
			}
			else
			{
				RunMenuClientFunction( "PreviewPilotWeaponCamoChange", GetItemPersistenceId( ref ) )
			}
		}
		else
		{
			Assert( false )
		}
	}
}


void function UpdateCamoUnlockDetailPanel()
{
	entity player = GetUIPlayer()
	if ( !player )
		return

	ItemDisplayData displayData = file.focusDisplayData

	if ( displayData.ref == "" )
		return
	if ( APX_IsCamoDisplayData( displayData ) )
	{
		Grid_SetName( file.menu, displayData.name )
		Grid_SetSubText( file.menu, APX_IsAvailable() ? "Client-side Apex texture pattern" : "Apex camo assets unavailable", false )
		HideUnlockDetails( file.menu )
		return
	}

	string ref = displayData.ref
	string parentRef = displayData.parentRef

	string unlockReq
	string unlockProgressText
	float unlockProgressFrac
	bool isLocked

	bool isSubItemType = IsSubItemType( GetItemType( ref ) )
	if ( isSubItemType )
	{
		unlockReq = GetItemUnlockReqText( ref, parentRef, true )
		unlockProgressText = GetUnlockProgressText( ref, parentRef )
		unlockProgressFrac = GetUnlockProgressFrac( ref, parentRef )
		isLocked = IsSubItemLocked( player, ref, parentRef )
	}
	else
	{
		unlockReq = GetItemUnlockReqText( ref, "", true )
		unlockProgressText = GetUnlockProgressText( ref )
		unlockProgressFrac = GetUnlockProgressFrac( ref )
		isLocked = IsItemLocked( player, ref )
	}

	if ( !isLocked )
		unlockReq = ""

	Grid_SetName( file.menu, displayData.name )
	Grid_SetSubText( file.menu, unlockReq, isLocked )

	if ( (!isSubItemType && IsItemLocked( player, ref )) || (isSubItemType && IsSubItemLocked( player, ref, parentRef )) )
	{
		ShowUnlockDetails( file.menu )
		UpdateUnlockDetails( file.menu, displayData.name, unlockReq, unlockProgressText, unlockProgressFrac )
	}
	else
	{
		HideUnlockDetails( file.menu )
	}
}

void function CamoButton_LoseFocus( var button, int elemNum )
{
	ItemDisplayData displayData = file.skinItemData[elemNum]
	if ( displayData.ref == "" || APX_IsCamoDisplayData( displayData ) )
		return
	ClearNewStatus( button, displayData.ref, displayData.parentRef )
}

void function CamoButton_Activate( var button, int elemNum )
{
	ItemDisplayData displayData = file.skinItemData[elemNum]
	if ( displayData.ref == "" )
		return
	if ( APX_IsCamoDisplayData( displayData ) )
	{
		if ( !APX_IsAvailable() || APX_MenuTarget() == "" || uiGlobal.editingLoadoutIndex < 0 )
			return
		// Save only to this client's profile; never submit synthetic refs or indices to pdata.
		APX_SetMenuCamo( displayData.parentRef, expect int( displayData.i.apxCamoIndex ) )
		EmitUISound( "Menu_LoadOut_WeaponCamo_Select" )
		APX_ClearMenuPreview()
		CloseActiveMenu()
		return
	}
	int itemType = displayData.itemType

	if ( Hud_IsLocked( button ) )
	{
		string ref = displayData.ref
		string parentRef = displayData.parentRef

		if ( IsLobby() && IsItemPurchasableEntitlement( ref, parentRef ) )
		{
			string menuName = GetPurchasableEntitlementMenu( ref, parentRef )

			if ( menuName == "StoreMenu_WeaponSkins" )
			{
				array<int> itemEntitlements = GetEntitlementIds( ref, parentRef )
				Assert( itemEntitlements.len() == 1 )
				int itemEntitlement = itemEntitlements[0]

				array<int> parentEntitlements = GetParentEntitlements( itemEntitlement )
				Assert( parentEntitlements.len() == 1 )
				int parentEntitlement = parentEntitlements[0]

				array<int> childEntitlements = GetChildEntitlements( parentEntitlement )
				int index = childEntitlements.find( itemEntitlement )
				if ( index == -1 )
					index = 0

				SetStoreMenuWeaponSkinsBundleEntitlement( parentEntitlement )
				SetStoreMenuWeaponSkinsDefaultFocusIndex( index )
			}

			OpenStoreMenu( [ menuName ] )
			return
		}

		array<var> buttons = GetElementsByClassname( file.menu, "GridButtonClass" )
		OpenBuyItemDialog( buttons, button, GetItemName( ref ), ref, parentRef )
		return
	}
	else
	{
		Assert( uiGlobal.editingLoadoutType == "pilot" || uiGlobal.editingLoadoutType == "titan" )
		Assert( uiGlobal.editingLoadoutIndex != -1 )
		Assert( uiGlobal.editingLoadoutProperty != "" )

		entity player = GetUIPlayer()
		int camoIndex
		int skinIndex

		if ( itemType == eItemTypes.TITAN_WARPAINT )
		{
			camoIndex = -1
			skinIndex = expect int( displayData.i.skinIndex )
		}
		else if ( itemType == eItemTypes.WEAPON_SKIN )
		{
			camoIndex = 0
			skinIndex = expect int( displayData.i.skinIndex )
		}
		else
		{
			camoIndex = GetItemPersistenceId( displayData.ref, displayData.parentRef )
			skinIndex = GetSkinIndexForCamo( uiGlobal.editingLoadoutType, uiGlobal.editingLoadoutProperty, camoIndex )
		}
		// Store the local choice before the server validates its supported skin list.
		if ( uiGlobal.editingLoadoutType == "pilot" )
			UU_RecordPilotSkinSelection( uiGlobal.editingLoadoutIndex, uiGlobal.editingLoadoutProperty, itemType == eItemTypes.WEAPON_SKIN ? skinIndex : -1 )
		// The real stock selection cancels this scope's local-only override.
		APX_SetMenuCamo( APX_MenuTarget(), -1 )
		SetCachedLoadoutValue( player, uiGlobal.editingLoadoutType, uiGlobal.editingLoadoutIndex, uiGlobal.editingLoadoutProperty, string( camoIndex ) )
		SetCachedLoadoutValue( player, uiGlobal.editingLoadoutType, uiGlobal.editingLoadoutIndex, GetSkinPropertyName( uiGlobal.editingLoadoutProperty ), string( skinIndex ) )

		if ( uiGlobal.editingLoadoutType == "titan" )
		{
			if ( uiGlobal.editingLoadoutProperty == "camoIndex" || uiGlobal.editingLoadoutProperty == "primeCamoIndex" )
			{
				EmitUISound( "Menu_LoadOut_TitanCamo_Select" )
				RunMenuClientFunction( "SaveTitanCombinedPreview" )

				if ( !IsLobby() && uiGlobal.editingLoadoutIndex == uiGlobal.titanSpawnLoadoutIndex )
					uiGlobal.updateTitanSpawnLoadout = true
			}
			else if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" )
			{
				EmitUISound( "Menu_LoadOut_WeaponCamo_Select" )
				RunMenuClientFunction( "ClearAllTitanPreview" )

				if ( !IsLobby() && uiGlobal.editingLoadoutIndex == uiGlobal.titanSpawnLoadoutIndex )
					uiGlobal.updateTitanSpawnLoadout = true
			}
			else
			{
				Assert( false )
			}
		}
		else if ( uiGlobal.editingLoadoutType == "pilot" )
		{
			if ( uiGlobal.editingLoadoutProperty == "camoIndex" )
			{
				EmitUISound( "Menu_LoadOut_PilotCamo_Select" )
				RunMenuClientFunction( "ClearAllPilotPreview" )

				if ( !IsLobby() && uiGlobal.editingLoadoutIndex == uiGlobal.pilotSpawnLoadoutIndex )
					uiGlobal.updatePilotSpawnLoadout = true
			}
			else if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" || uiGlobal.editingLoadoutProperty == "secondaryCamoIndex" || uiGlobal.editingLoadoutProperty == "weapon3CamoIndex" )
			{
				EmitUISound( "Menu_LoadOut_WeaponCamo_Select" )
				RunMenuClientFunction( "ClearAllPilotPreview" )

				if ( !IsLobby() && uiGlobal.editingLoadoutIndex == uiGlobal.pilotSpawnLoadoutIndex )
					uiGlobal.updatePilotSpawnLoadout = true
			}
			else
			{
				Assert( false )
			}
		}

		CloseActiveMenu()
	}
}

void function CamoButton_FadeButton( var elem, int fadeTarget, float fadeTime )
{
}

string function UU_CamoWeaponRef( PilotLoadoutDef loadout, string property )
{
	if ( property == "primaryCamoIndex" )
		return loadout.primary
	if ( property == "secondaryCamoIndex" )
		return loadout.secondary
	if ( property == "weapon3CamoIndex" )
		return loadout.weapon3
	return ""
}

int function UU_CamoSkinIndex( PilotLoadoutDef loadout, string property )
{
	if ( property == "primaryCamoIndex" )
		return loadout.primarySkinIndex
	if ( property == "secondaryCamoIndex" )
		return loadout.secondarySkinIndex
	if ( property == "weapon3CamoIndex" )
		return loadout.weapon3SkinIndex
	return -1
}

// Custom entries are deliberately not registered as official unlocks or persistence refs.
// Every callback above handles this marker before calling a stock item lookup.
bool function APX_IsCamoDisplayData( ItemDisplayData displayData )
{
	return "apxCamoIndex" in displayData.i
}

void function APX_AppendCamoPages( array<ItemDisplayData> items, string weaponRef )
{
	if ( !APX_IsTargetSupported( weaponRef ) )
		return

	// Preserve all stock/Elite entries and their pages. Reserve the first ten pages
	// for the baseline collection even on weapons with fewer Elite skins.
	while ( items.len() < 10 * NUM_GRID_PER_PAGE || items.len() % NUM_GRID_PER_PAGE != 0 )
	{
		ItemDisplayData padding
		items.append( padding )
	}


	for ( int catalogIndex = 0; catalogIndex < APX_CAMO_IMAGES.len(); catalogIndex++ )
	{
		int camoIndex = APX_GetCamoIndex( catalogIndex )
		string camoId = APX_GetCamoId( camoIndex )
		ItemDisplayData displayData
		displayData.itemType = eItemTypes.CAMO_SKIN
		displayData.ref = camoId
		displayData.parentRef = weaponRef
		displayData.name = "Apex Pattern " + camoId.slice( 4 )
		displayData.desc = "Client-side Apex texture pattern"
		displayData.longdesc = displayData.desc
		displayData.image = APX_GetCamoImage( camoIndex )
		displayData.persistenceId = -1
		displayData.i = { apxCamoIndex = camoIndex }
		items.append( displayData )
	}
}

string function APX_MenuTarget()
{
	if ( uiGlobal.editingLoadoutIndex < 0 )
		return ""
	if ( uiGlobal.editingLoadoutType == "pilot" )
	{
		if ( uiGlobal.editingLoadoutProperty == "camoIndex" )
			return "pilot_body"
		PilotLoadoutDef loadout = GetCachedPilotLoadout( uiGlobal.editingLoadoutIndex )
		return UU_CamoWeaponRef( loadout, uiGlobal.editingLoadoutProperty )
	}
	if ( uiGlobal.editingLoadoutType == "titan" )
	{
		if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" )
			return "titan_weapon"
		if ( uiGlobal.editingLoadoutProperty == "camoIndex" || uiGlobal.editingLoadoutProperty == "primeCamoIndex" )
		{
			TitanLoadoutDef loadout = GetCachedTitanLoadout( uiGlobal.editingLoadoutIndex )
			return uiGlobal.editingLoadoutProperty == "primeCamoIndex" || IsTitanLoadoutPrime( loadout ) ? "titan_prime_body" : "titan_body"
		}
	}
	return ""
}

int function APX_MenuCamo( string target )
{
	if ( target == "" )
		return -1
	if ( uiGlobal.editingLoadoutType == "titan" )
		return APX_GetTitanCamo( target, uiGlobal.editingLoadoutIndex )
	return APX_GetLocalCamo( target, uiGlobal.editingLoadoutIndex )
}

void function APX_SetMenuCamo( string target, int camoIndex )
{
	if ( target == "" )
		return
	if ( uiGlobal.editingLoadoutType == "titan" )
		APX_SetTitanCamo( target, uiGlobal.editingLoadoutIndex, camoIndex )
	else
		APX_SetLocalCamo( target, uiGlobal.editingLoadoutIndex, camoIndex )
}

	void function APX_PreviewMenuCamo( int logical )
	{
		string role = APX_MenuPreviewRole()
		if ( role != "" )
			RunMenuClientFunction( "APX_PreviewCamoChange", role, logical, uiGlobal.editingLoadoutIndex )
	}

void function APX_ClearMenuPreview()
{
	RunMenuClientFunction( uiGlobal.editingLoadoutType == "titan" ? "ClearAllTitanPreview" : "ClearAllPilotPreview" )
}

string function APX_MenuPreviewRole()
{
	string target = APX_MenuTarget()
	if ( target == "pilot_body" ) return "pilot"
	if ( target == "titan_body" || target == "titan_prime_body" ) return "titan"
	if ( target == "titan_weapon" ) return "titan_weapon"
	if ( uiGlobal.editingLoadoutProperty == "primaryCamoIndex" ) return "primary"
	if ( uiGlobal.editingLoadoutProperty == "secondaryCamoIndex" ) return "secondary"
	if ( uiGlobal.editingLoadoutProperty == "weapon3CamoIndex" ) return "weapon3"
	return ""
}
