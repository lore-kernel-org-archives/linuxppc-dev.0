Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FBB606A680
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 11:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=a0uGXkfm;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=3gt0N/mb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgClx64VVz2xqt;
	Thu, 03 Dec 2026 22:57:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=66.159.254.51 arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796298197;
	cv=pass; b=fNqyNLVjfow6yuhJeAomnSfemVZVfioei0FIENVkGWL3efkEEl3dhOh/ED43YlJlOrAgn4Vhrwm+yQtVRXqYR/mtaml/hpAWJXc24AqOi2L0KDTl6ZyVD6udk9IhczL3keo343fqvNyWkRAFDHd+b+ImP7/3sVq6ytZLrMuxvoaztCwDMAK/AJSFq98xxnYpSfvFZqxLC5U5DMsBIdSn1NzgPPlnDBbNC9QCkyv+0jUO/n8YP7eKTZx0bb3tDooz808RsEa+WWF8sD4RYE61jzp5e9/boYcRdAjp3kVfwpVp6Bn9HF4Hl6Rvz2/546NNeMlzWoAW/h5vi/nxdBwaig==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796298197; c=relaxed/relaxed;
	bh=YtyTN1JUqxlPq1eqT2VTX/1AYNsUWcjlm9iXEZvNr4k=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=IuMB29rdnm4JXR3m5NQVmTZZtdOvneJVtLRK4W+B0QbLYi6T8uSqXRWegvOXmt91EkCL+eRP1jopSIHiZifViJIgwmCh8iWKDkp4VogEy1/CFKkfh514NBSndJD0z2BDQOseeOTTE8Avi7NvXi4o37/OVNga8tbdayZ9cGZOGwlybUi+i5CIKx5tiaiBcq+s80IUHtEFXl2U/dw7Jpv38byItJi+rscUVDy/8JbEYRQpG1V0fmO2Fgf9kaI1Dl406SjTlc8PHQA8WfkXpelaufKtVaYTKCKb7RHzEptOIOdEZG6cYtAfSSf9T81xqqoNylazPyA12s5OvlLUd7vfpg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae; dkim=pass (2048-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=a0uGXkfm; dkim=pass (1024-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=3gt0N/mb; dkim-atps=neutral; spf=pass (client-ip=66.159.254.51; helo=mx18-00a35602.pphosted.com; envelope-from=arina.kharlamova@mbzuai.ac.ae; receiver=lists.ozlabs.org) smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=a0uGXkfm;
	dkim=pass (1024-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=3gt0N/mb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mbzuai.ac.ae (client-ip=66.159.254.51; helo=mx18-00a35602.pphosted.com; envelope-from=arina.kharlamova@mbzuai.ac.ae; receiver=lists.ozlabs.org)
X-Greylist: delayed 753 seconds by postgrey-1.37 at boromir; Thu, 03 Dec 2026 22:43:16 AEDT
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgCS40w8wz2xL4
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 22:43:15 +1100 (AEDT)
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B34NXml3958010;
	Thu, 3 Dec 2026 15:30:17 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=YtyTN1JUqxlPq1eqT2VTX/1AYNsUWcjlm9iXEZvNr4k=; b=a0uGXkf
	mE6ASFjPiQvPw2kp7BpA6VfbfTmsefRH1ViaDUBRuDXO2W/X2zuzv/jNH3KWOl+9
	Qebq93tjzusYsbVr3qjPPsB7PByuW5WP1l9MRW3AZ8tzwKIcqsDnW8bNLrMjjQ6O
	IsuXVdHCsM8gci+QQDGIXeSnvBPwsJBKIGK+fv+KN7vMuvpw3q44OV3RXeJkLsPd
	6YX2ptKX5/C3igh2AhE/vqb+yL311C2hF6CAwiYczDortsaYJ3716YEbNaebVANJ
	4u6isnFar9Jxs2yeu/igiv515hol9aFuyAUEaZ5nLLUMbD2RL9E3GKUVcgDPosDL
	6TgS5noKrijStrg==
Received: from dxzp273cu001.outbound.protection.outlook.com (mail-uaenorthazon11021138.outbound.protection.outlook.com [40.107.54.138])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4ja83510fn-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:30:16 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NhbwjiiWM6z7vOepO/vrGDVMVDr1XoEa2Pix4z/0konGD0gCUHOxWeHbeaAtgCreSFSUmpxP+elLaQTYhC/o8mdj4tEb597oB3QVfMWSkkSIgh4ukvOOLxv2qhsz3MdQ8RtmO+ZumzKknZPpeZf30kDbm8vdDuUAYLvtNFb0Ad7g0x3Zux3Z6/H+0WhVnRBN9GAEmmzdBiU0hrueIdemYEVBSZEEzZHqwnKXfYlMLb3jqAVXLF2zp9Ywl15SVZDZ3oh6dxM9nSOUDPMu35eSGF3pYIDkO/x4vAz4e73FWixxIz34dAxXV0MLdzaB2adU87sp/cZaPcKoRBD0OHJFvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YtyTN1JUqxlPq1eqT2VTX/1AYNsUWcjlm9iXEZvNr4k=;
 b=lrYn3IKIP1YgUiZUduLzVhuSWnMo+wZt4wIyyrpvxm8LU6Z+zxHIwni4a+LNN+W1MGS1inirP16pwRUOYdb+w74Ioumwxl35G1E2zc8T4FyBj9QuAb5glInsq9Gl1dieibK83FJFoN0R8VZDyQkWtXkgWoNkUjrkU04yOYQiclzb9VTFPPHGsqlade7dAkkTaYLQo5JoHLQVQfwkVHkUEcj81WGkapTv7gYk3SRLWZW6g/HUTZJW0G1g+zY8ymzKd6zJFCOKI30BiUDkyQb9JXyhiS/oTwFqGj46xPOTNNFkCe3ws+rnyZgCijycDqeKgfxQdfqdYKfKvtQ8EXStgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YtyTN1JUqxlPq1eqT2VTX/1AYNsUWcjlm9iXEZvNr4k=;
 b=3gt0N/mbLf258gv6uKGehs3s2+a2ZicQ/vDbwj6SPRfme5KkmIJzfKrL5e8LrpkeCxAyqj16TqgXQsXKrwADXQFKdLc9MNQgr4BCrBRGu1OZBH4KaueW2MeuilFs0faGXiqK1XuBmy/HxK3v1jfRaXI+vz6UDvtusJENyanb4zc=
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM (2603:1086:300:55::12)
 by DX1P273MB0233.AREP273.PROD.OUTLOOK.COM (2603:1086:300:10::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:30:13 +0000
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3]) by DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 11:30:13 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: Damien Le Moal <dlemoal@kernel.org>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        Niklas Cassel
	<cassel@kernel.org>,
        =?iso-8859-2?Q?Krzysztof_Wilczy=F1ski?=
	<kwilczynski@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Philipp
 Stanner <phasta@kernel.org>,
        "linux-ide@vger.kernel.org"
	<linux-ide@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        Weidong Wang <weidongw@illinois.edu>,
        "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
        "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>
Subject: Re: [PATCH] ata: pata_macio: Do not disable the PCI device on suspend
Thread-Topic: [PATCH] ata: pata_macio: Do not disable the PCI device on
 suspend
Thread-Index: AQHdgciiJfGD/E6Tj0i2tLQZOwjWlbdJU4cAgAHcLoA=
Date: Thu, 3 Dec 2026 11:30:13 +0000
Message-ID: <65479AFC-B144-4EFA-BE5B-6DDD3EC39692@mbzuai.ac.ae>
References: <20261201-s2p-d104-v1-1-df4a9ef2b79d@mbzuai.ac.ae>
 <fe28bc08-5241-4107-9e9f-9b0a5ffced97@kernel.org>
In-Reply-To: <fe28bc08-5241-4107-9e9f-9b0a5ffced97@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX1P273MB1081:EE_|DX1P273MB0233:EE_
x-ms-office365-filtering-correlation-id: 59d1a229-df14-492a-7035-08df5130cc43
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|786006|10070799003|366016|1800799024|23010399003|11063799006|4143699003|6133799003|18002099003|22082099003|38070700021|56012099006|10067099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003;
x-microsoft-antispam-message-info:
 JA7f9nidaw/QoObYa/Bw3nRRtApa2o2/Oli4SlvwWMGvXIaELjOLVU5yPZ0ci3sZPQGsXoJGNJoCUv9l/8GN5sOOUcrvhnRNrSDEgorspQWwhkFZasA9DeYWeipeByH47s2zMpW+Z1hNMZ2RNt7vLlq3dzDnIIEXetPGgReH7P2j5RrrLmA1cSC22s3eW1dYYyUKFfGRGZEknq+geGq9gEdmP2KmGRAPfcVWYzgc+QywIxzA69ECVbgtNwAqH8j5y60ee745D/z+s1wvD39JrVaRwRwvJ7TcJogEH6+ztO/W3kD8PN1u5k9RbZEwViVjrO0IYXRgr3o4SYJc0C6/bwVMdEKc+TnNYSsUfBMjFCUS4ZBRmmu+5y5b3tNu4z3FrTfK4xnDpehgo44gOWNyhRcPyn9rxXrqfj+5hjnrM4uy+WZDKvAAPTgEVGxANfy96prwq355Q9cuvq4UOOnx02JywCubN61yLvXIMLNVKBy8CiUi7eQDbM391iLy+TUPSUOmtkgII0nVHPArYCs+OCC05NHNeroq3hQCsHyEXuTiAovBsmwxMFmbgaxB5dnL5Tlu8+nCfIjpycUd9n0nB8a84iw3qgjcMzCXmGFbIqU1LKcMvd1HehMJOvtJ6XHeJ9qwlC1yIW4sHW7BbL49dFkTeL0S3S5Xw7Ot4GZPTpETn2BNnlyamjaqFBQrp9T10BKd5foa4IqOkRzJmimfrAvmuz4V6gTCOVJhJ1sOWX0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX1P273MB1081.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(786006)(10070799003)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(38070700021)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-2?Q?L8YwvsOOf2mWFTTEqEQxf4LLmuyKn8R+iSNE92Z9LKtHLceUdEG9ZP0hLX?=
 =?iso-8859-2?Q?v22Yh9Tg8o/njTRxgT91HK9/Oj6I+aE80anwPYZDG3A0qeiAHX9cz6oBD8?=
 =?iso-8859-2?Q?HXmjogw21y57iji80/f/RghM0eNv1/M55eQgc9osLwx7UyR4WOn5fRcFEX?=
 =?iso-8859-2?Q?fWWWKMknAzqJbV/M6wF7oQGccJ4l3MRFhSW3zjTM+o1PNgLQfbhqZim0UQ?=
 =?iso-8859-2?Q?2ghAxi6XJsd+BkQoL68qP8oH6nUUBIabfy/quSYXc5qmBcsxJNAClQBKr1?=
 =?iso-8859-2?Q?FKhNSyUzh+BVQtOtBGtmEyXL1uNN00xqUFiEqndNqYJ64W+Y3jMYhqXIzH?=
 =?iso-8859-2?Q?yWB6XNtXoGzJswRyzWDH/I8VF39OtATiOeZMyE7i0dTu698vD2l1wYX8el?=
 =?iso-8859-2?Q?uh4B5NbdfKYi4+XSNA7/PYR+S8yM+ynCo/1XBKW5E7fOw98woUPtfbzGrJ?=
 =?iso-8859-2?Q?Pz79abmiB0u1+/ZabH0CBkHduliOMxRTXhvq3QxHHtOn2ACZrsaEJQdLbg?=
 =?iso-8859-2?Q?pBNXbFTMzNqqmiTB47maEEQdQ9vUtjEL1ZG7TdQh+/F9+ECzFmLSgdZ0Ox?=
 =?iso-8859-2?Q?4ENDgFyPoEB6Lps3HSmi/FBY0Skj5Xk5+g/7MRwOzBxZZO5oV+FGq+23Qb?=
 =?iso-8859-2?Q?PULv+IGgle5au9cSCdox/QVKrHonoVUrDUajo/1Qni9ArRsS2WVxs+tIYc?=
 =?iso-8859-2?Q?LzxDWOyDzx5r52Uy76wji6VuIpurRzkxKhCM676zQByHWqe1zhxMlbKQH7?=
 =?iso-8859-2?Q?AqXs9QCTatltDLHn89r5aekDG7hYzJnliYSCJfsYehVCd5bHI9dZA49YrR?=
 =?iso-8859-2?Q?hYxdcvJFuedjzlTGiiatro/QrVXcwzp530MvmDrm+TCi0oFwmDaMiuxWj9?=
 =?iso-8859-2?Q?exJqghSz4Pks7leQaeNqMPCzFK7IRZ+hbp7BEP4PWzCraIHCTC3FmyXZmh?=
 =?iso-8859-2?Q?309nposfDl3H1zSLMr9NX6n4wgNW5t6as9SiGdPi6aACIzxCq2o3sUOtLS?=
 =?iso-8859-2?Q?EcUte56NiEi531lyCf9FT7Q5bBA9S4+ClvLHkbjUH8vXrTgZS4//UHimcc?=
 =?iso-8859-2?Q?LtwTinO3Oxlipxapkm9OSN048m6ctx6qyqbzWAEjJdtdytrtwsCPaMVmHx?=
 =?iso-8859-2?Q?682G021SpcqOrU08457/2bnkvUmqcR4RjMEIQT261b2vFhO0FH6RFXwQ1k?=
 =?iso-8859-2?Q?ukEtu5HRq/MchvD7XYYy0LjTr46HnlP19bynsFKVERW48hxCVph1qgYU1D?=
 =?iso-8859-2?Q?ONQspr1p31v/AJw+2pjHnT6+8fOOlQPKwmOaGuNT2LtBSjWCg/Nhp9Nd9X?=
 =?iso-8859-2?Q?uhzUBLmNas19SEoVZi+SDUegYNho2Jxjq8IfyviIDm+vDcD32yxycATb4R?=
 =?iso-8859-2?Q?ta6mj3mbfLY9Uy42Kd14glsUMfN6FdjpA2kNEzVe1ZNq0LnCe8KbV5FkZi?=
 =?iso-8859-2?Q?YZ4Q/TyP0ELya/MQu36+wey1t8hip7IuAchhdGjJhFDj6T6tum3Mj7dH/j?=
 =?iso-8859-2?Q?Ohobs5qKOayhstohDnjK5t4mdquf8quMn3DBAYbOj2aU/IGwI+REmhIwpu?=
 =?iso-8859-2?Q?aXa+WWwkH8VZDuRud8CLviJiGaCOeui4+pmnZvLj/LQ6neVi2cnoq1M0ZL?=
 =?iso-8859-2?Q?2v5ildcO9Uz18zHMlTfUzgatSV1/0oswaZFuX4xxtEQTVE6F5fJox6HMhJ?=
 =?iso-8859-2?Q?YLiJihi3fREIzG+o0jCxuK46nJ2bQmFOP2/20v5KayOc/0ykyxZntCKTww?=
 =?iso-8859-2?Q?fXmQBW9B0x8gm/J/boNS+SkkD68Tuk4Mi/iMYAb976pc8oag3pY6tAEyB7?=
 =?iso-8859-2?Q?GmGXz9sfTgnX4Q+J01hgtQDIrBXqmUkhDpe2teHEXZhR46X0wrYJ5/UVW4?=
 =?iso-8859-2?Q?pv?=
x-ms-exchange-antispam-messagedata-1: GCPW3OngLn5ZnDlXxHdllNQrq0pTyM0qbMk=
Content-Type: text/plain; charset="iso-8859-2"
Content-ID: <E3602607B986244792CB6BBB74E60173@AREP273.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	Kl1kQkvQcXitFzK0wTh0UMxvlM0s84S+QgLWMELXpbTBrqeEGPql8FjXREoGn3pigHKDZxPNuOCEIc3lXOl1FN3NxKfGsSXPYLBW2jkdu2Gz7SPT/7FTrkIooj+uCRtBqz3v15SRnTBvxRFw+epRFqZqyB1Uru7EjpBKPRyt/Jz+Ktxm2igB29FnMR38gIqJ7/zw4ijwPgAtJFNU2iDHIAXQfc4CTEgIhTHAlOYfkILLSjZRSHoCAGCpWBrRtEo5Z4xKVO/ouUOm2umO9pBZqSiQdagB657SFCYBP1AwFDQsUOVHpDE9im7139co0dUHnVOgpbT4yrt50g6aO8qkzg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	UfNtiP/+nQKJzDzIbvZTtsoRMRcZAxJLHQrUKy1DDpqaxEswC8on2YWBUpvT+H7RpOauSAQ6pYWwQwTpJdsUkEX1UXtKxAzNQt5LJYNC2JvrCgvGxHNs37PaYJU4Fx9gfGXPLmul4ieX1FiMQzDowc1YpRdu0FVGIctn/azgZcWDT9FOg4khdOCsY4An3gqzTx9DK7Gi0ritsYcwvIyXeV6/hpkgwY6vvXAx0byoxRhZ5+Ifa9QUmYKaxlxz4e/MdpB6uvEPctd35ZfwX/03TJztNiYrFx0KWSBo78koTEcOGYE6Qwu2jCgRt5e6Q4Zpp4nnUD7ukU5mZf+6VFn+64nnSUaGatZu799tq/A6A1ZpOuK3kqgYFp2yjejildlPHRp57EnkDsViovkhY0s1RvtYvbI5j0W1iaySzJripbtdi2CGZMFCYOi+4ZrbrzfRvdnS1w/J7da3ep6OgvvtwmXSlBd77KkZgv2WmegyMeuj0DOKKpUVm6zjUznSilLOaJcm/9wGwifofZ6AOk5ps6VTtELDeKfnju9ml4HGppsn/t7+SpiuiJKuClwitOo0uL9gTnvmqvLc2ucWs4gmsyipP6rP35Kfw7ogyS6WBc38st77zBPJ8iv0AXzpTMa3
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 59d1a229-df14-492a-7035-08df5130cc43
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 11:30:13.6719
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qw3U1HL3cZErFXob0IMQyoa6A7dtD3lq7Z7M4mqoSgKdOCM1PAfa54RrFbVXv+sNkuEXletrvQ+vrL1Htd5WbeuqngAqheLrju5uNPmw7bA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX1P273MB0233
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX3h9eW6HmaiBU
 51OFhmQT/rUapjFSGMNK/0HPhiqFZm9CX5nLJx6IU4lVfvkWZ1xpwXDSxLG6vNbeWJfX964z8R9
 qfUde7u60aUBmKqrxzVX+maZIbVSs8K4QYo8SoP3S95rlBiO24KxOJn82K+XQI/3iAGudk2rOZb
 fUB4lCMbXhUJBfC51HaeAsb54p3GJWkMdpYyAAijS+xCfe3v02lgkqqLgU9ROWDhA7Obga0Q0ZC
 WbQSeRirTMc0C+vtmW3kR3JY+fDKzmqQzkbwZasQovIF3pUsJIbkDox1Xu4UOtWD11oQ2nz1con
 zUziiLlmZNwh9pJaPdp/eTUzyFFFTLeCQ8sw5GcW3NrNzGsR6aD7CAHIF96zo0liF8IO1MjzyuO
 N33lmKXt8YZfk48PoA0B6bEPmZ9fEsVmHDpBPZruNrk3AGErXUCbAOdcB+/mH1J4iG4039HoxLU
 R/Vl5P80cyPpz9X+MZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX7DCzAk+tWEc0
 82/+Za75E4k9QBVNAbafLzcVVNcTU1DOJX6+y6/vvE/pfCaPt9kqbzDbgDP4UV6Y2/UUq0dbKGr
 1j4N1yL9wusPz80SrFN+9cf9FyD2RJY=
X-Proofpoint-ORIG-GUID: 127bDwTh_pGaftRjKjqbsyS1gKVlCmav
X-Authority-Analysis: v=2.4 cv=S79MU4sP c=1 sm=1 tr=0 ts=6b1152c8 cx=c_pps
 a=cNpxOzvt9EHNvUBgWnBWSg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=-CRmgG0JhlAA:10
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=VwQbUJbxAAAA:8 a=Go6DadjCt1EHRxD4HEoA:9 a=jiObf9B0YAUA:10
X-Proofpoint-GUID: 127bDwTh_pGaftRjKjqbsyS1gKVlCmav
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11984
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> This needs testing.

Understood. I do not have a PowerMac with this controller, so I could
only compile-test it (pmac32_defconfig). If someone on linuxppc-dev can
run a suspend and resume cycle with it, that would settle it

Thanks,
Arina

> On 2 Dec 2026, at 11:05, Damien Le Moal <dlemoal@kernel.org> wrote:
>=20
> Notice: This email originated from outside MBZUAI.
> Please exercise caution before clicking links, opening attachments, or sh=
aring sensitive information.
> On 12/2/26 04:17, Arina Kharlamova via B4 Relay wrote:
> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> >=20
> > pata_macio_suspend() disables the PCI device with pci_disable_device(),
> > and pata_macio_reset_hw() enables it again on resume with
> > pcim_enable_device(). Since commit f748a07a0b64 ("PCI: Remove legacy
> > pcim_release()") every pcim_enable_device() call adds a
> > pcim_disable_device() devres action, so each suspend and resume leaves
> > one more action behind. On unbind they all run, and every one after
> > the first warns about disabling an already disabled device.
> >=20
> > The device is enabled with pcim_enable_device() in probe and stays
> > managed until unbind, so the driver should not disable and enable it by
> > hand. On suspend, clear only the bus master bit, which is all that
> > pci_disable_device() did on this hardware, and set it again on resume
> > without enabling the device.
> >=20
> > Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
> This needs testing.
>=20
> --=20
> Damien Le Moal
> Western Digital Research
>=20


