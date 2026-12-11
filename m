Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0705D606A327
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mvdTEpDi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlznH6cqfz30Vb;
	Fri, 11 Dec 2026 17:14:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969683;
	cv=pass; b=Oc/70hy8TtdTVDCuzEsbP3rDvyXJw4vU8PL+GvDH4PO3Rtew27GIb1rx/LAIxLca3VX2tYktg9nFIdgItARCqD2uKw5+O+SN3rjWCvF2e2dKe1PIgQkFLXauZy/qkxaYr8NXgIwlOwCW73pLvDg93a6zAc6O8b9U5GEZa2BfXxdU5kHA15De2pclK4Vyx7AH0hiKHF0BoRuSPjy8L63Vs/ZMdoFwS773Krj3XoXbBTV342fJEV7+cXGRpUjkOMqtk5pAfnH3SgtLyaDGvmlv9T4q5bDcE4Y1XjvulpzOO8dq9IP1Ske5RqAxjHl97HBKfxZZPjY58g5Io4pVr4KniQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969683; c=relaxed/relaxed;
	bh=++dDAJ/BjiohmzRk5zORTbWt+t9anEPI4vzdvIS2HGw=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=fHc2v8DgFv7VrMnHzrxqayEgyWREWKkmdawvUNf1XdMuA3xkA2arJHdVO8C/ddOseGizusBFMH1k4pkbXpHuii12kGOMV0ceNLxT9rnxAb+rGghu46g8hsXu9jW2Qn5GovR5NjI+/Cg+r1OLng47LueE35ytYe9qzK2VL+6DtSKBVBS8Q3t4cOszfeKzxyocN3gRooIBDJ69KTfcbGN7qzbkLanDDk9GKpS/QpHnNEGl2GNXW9oaGZO9+UiWCSAbEBQIsBUbpAJML//X0X8SIfqMgpDO10nC2JZpdJt1PsV0cyagNJh+sTxgz1x9k7BeNBiSGHmRHwZAthe1ICFjzA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mvdTEpDi; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mvdTEpDi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlznG44zLz2yVF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:14:42 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ofviUy7gvDrjdE39N4NBKsViwEFc+jkv9Q9rKPA0RogKp3DdGs02qw9zGiyx2oijeFTn+VXTnTMQWhVSV6Z5lRN3MkFv+OMVLzYkTg0XZ/8SFM1v0ozVSEN7Wv0QksVr2ufA6N7iisZhVoqauV4snYdwHJVSlH3WkK/ziqmO/RARF2u9tVRinfNnVdRDX3ahPl+Fd4/rMpwPZbc1fUlrkNExWvuC249O66J7DPbTRI4+rtbrw1MJ3sbVajs6YWL0njS6AzJFp+mNSSCdTuXxwr+dKHkddzysC8uxk2jzdD++6EuYkctyZ5PgU7YTF6NTVhoZn59kJNJJL8Rxaclieg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=++dDAJ/BjiohmzRk5zORTbWt+t9anEPI4vzdvIS2HGw=;
 b=Kja0YuVMImH9/DAOqz4wLRrpqLUL3PBuxtn6rccslsgmDQmk8gavPzAWP2g3rAZr3wGJsj7Uci57YhkK/Gw6FmKQF9RzQJaHcoBdaNMe74FHRCbHkluC5xDHYDoqPUzG0nwiaxo0hy+CM2UZ6NtceNNjQDIOYHDzI8H46PHIJy8juOswjzEvJ/IlFJxRH6TMcsirckr5T1EqxYRyKwz6PVazHzhS9RmLkSXRdYXUEVhdFLeZBNJzPKVnSycdUxJa/HviaKwy3rLrbAPBfTG/h16YYMRiISWxfokId3SXV3s1uGWjVP+N+NXvqtJgcBLbji8ZAVc0uBtctEm3hln28A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=++dDAJ/BjiohmzRk5zORTbWt+t9anEPI4vzdvIS2HGw=;
 b=mvdTEpDiEEPP7W140+A699TLhgY2yO6K4grejn8yI50kTd9b90/5/+QcmWt7zyPjXnV7n6N9JaT+7QydhxuolEz8uGwU+S8IiQGa4sfVPhnM8DzytBsSTc0TKQ2udlalll2ZfFUPEs+pXBV68QNLt6gtTXpTN+HZ+A7MNBojZW6O+9FP/6yh5w4dDtDMGZlWizBGzsWGK/zYntE1s5USxSMhAD4FEDcOkXr514MZk3Fxul595AzrQayJjMiYi0TIGnvbrfDAz7nkHZ/DsUFWy/7TzPby37tAmBLU6W8xhHWSIklXvaZ3JGKoCFRGuDtP8gWjDwpSzgXobn6SZqaBWw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by ZR6PR04MB935602.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:14:27 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:14:26 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	chleroy@kernel.org,
	richardcochran@gmail.com,
	andrew+netdev@lunn.ch
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 net-next 13/14] net: enetc: add a generic helper to add an NTMP entry by key
Date: Fri, 11 Dec 2026 14:18:15 +0800
Message-Id: <20261211061817.597311-14-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0238.apcprd06.prod.outlook.com
 (2603:1096:4:c8::12) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|ZR6PR04MB935602:EE_
X-MS-PublicTrafficType: Email
client-request-id: a2405fb7-adac-4b4b-aead-ddb190dd92a1
request-id: 2f944793-9a6e-4e25-3799-08df574e0237
X-MS-Office365-Filtering-Correlation-Id: 2f944793-9a6e-4e25-3799-08df574e0237
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|19092799006|22082099003|18002099003|921020|10067099003|261021123027099003|56012099006|261028144727099003|261102130727099003|261022075727099003|261022105027099003|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	9zqa+igRviaRREgU1wAyHZaSrJvCiNyDuQmygTrCzzE39cXIzrXcpUnLi6n/2MumBOQSvYDqG2wpeQOV3qGN9AcHdt++8gFNVNiMpoJWuQecCDfLB+HFFqkqjCJqVvctjJS8xAxS7zkSza3UV82/eRxUH5dVIRLKWobYEHjjqnjDSSjKhxHWR5C+5Sdl6BHjjhqLjBqdrN1EPGMowulS0CGwdgIDh1g9Hr/9EcN0bYD8N1cV9TpG6hHuqOWdQTMQVYdv0uTUZY5AsENjLE5HMi5HMrz1rpumiGvVASs16aMyi6lts/szI1+53R19W2rzgne/diVdmRPrliz598HP8GBC+potkJX9Z4wRCcjlHDdTLgr2L93b6bXDawRSp/emRGAQ/dP3hvPqXsZBQ6ITHfGZN+98t7OFk8n4tDixF4m5dqrN/D8RohGAE+Itu1QcNjdm6wPq0+9rFxfIWFBt6BHV+ugCSE4//qtbm0DYGQ3R9hW+z3jqXw4INWRndcJ2bO9z0uGtEGcFUfSo23h5dYJD6aMOkoi09RVkBm5wJQDuN5iexmeHljWD5qouJQbFWN+e8/BeiNa2suG5eYzuc+ZnFVjxja+YTdz/ck2uBS2K7WUxJP8EVFvb0FEtiev1rkyMg1OqoWoMlfigvmSVAoLgFdpUDSRCQsYJ1xcoBRYmdTXlnNZuR/oaIFhbtBy+wwnb1dh7kVM6PgTyrBQ+Yw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261102130727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(6133799003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AvdAGQqDMQRt3xvI/XUPfA3Nk9vEEniU4VwcaCsxVpwiZZiR+YW42zbFqdQN?=
 =?us-ascii?Q?WpJfifJtiDcVo/J0hdgo8r4Jgr/KnyPd/FC7Phvpg0bNkLH5QFToZPHqd1I6?=
 =?us-ascii?Q?CSvwHJlYliMnCFI9jx//bc0aoDxm2ixjaHCwGCUBStllz35lB7p/4QRsqSYw?=
 =?us-ascii?Q?5N3IkyRMeK4Hby8U2X9I4eu09Fu6/WO2VEix+LR3rno/rtKX71tGRNXUPblF?=
 =?us-ascii?Q?Zt4/OJaxfp5alRtY9ugOYMg61SOPxp0AZZrxyHSK6aTiU9GHiQ6+coL8so13?=
 =?us-ascii?Q?+jZ3kcd9GQ/ynjhnmjmi/1G94d66C1Q6Kxlb4SOLe02TdpOIG7UdsJwfYdtM?=
 =?us-ascii?Q?NothdZMzwGoLkW/+JvAjjLkfXtRn5MFAYtT2bhkq5PhfPz4Q8Bwmut9N9tqb?=
 =?us-ascii?Q?fBwVcxHsgjxpcylTJ1oQsyz066wDXShLrV+oD3m7QXznfihbtg0vOLyHqAI6?=
 =?us-ascii?Q?345UM2Pnf32R5J1pO5p+QW/JGXofduBZ20AY7YY8fzr9+HXi8vl/iJPg7GTE?=
 =?us-ascii?Q?jtnnOoDHIruxcmAdkjwUjAhMSa69wth2sSiQYFewo001PKIEuJDnzAOXD6bU?=
 =?us-ascii?Q?L1K4G16dNyTvO7LFlPbKsp0qV+fZ9Avlu8T72CAkhK+Syc+ROKxV8Q+//hW2?=
 =?us-ascii?Q?T3epppK+Fa+PNoZJdTWfsXX0vY0MGQyPHJ6e1VhdDpcZiaTFiSh6vEQIkgBA?=
 =?us-ascii?Q?HeGFAYFCmeT83YLIySqAMPQugw5ANezcmjaJmnW8r8b6YBzTGd57j0bkSvex?=
 =?us-ascii?Q?PMarvQMbenBpURI4p++dlMVhTV4E2KJK1LEBxMuWZ7schLf1ITrCGfX85WcX?=
 =?us-ascii?Q?De95GQnaSskLBDVmZc0hnmlsU7DYaY/DaUSdPQaHTHAPoeY+/rkPKrAn90Vp?=
 =?us-ascii?Q?b0srH+ZTB9BjyuQKrA6sNjcU2MXxZELnMQj0E+k93/npnE0moW6D4wcbX8jl?=
 =?us-ascii?Q?/yVwvqMVK+9p/jCmO8yuHallbtOBlpwTc0djXEXOiwY0OhstQ0zgQkqYwBK1?=
 =?us-ascii?Q?aynUZtvCpRKlwE6YRReumhJCIK/IPefXa3q8BuRjqfH/A2w07K+n9glXBodF?=
 =?us-ascii?Q?elnvROZJSqYxoZfOJo7hHok1BWAbHSFdk1cF5de8BxQLtYoh54OW4kwVrl4d?=
 =?us-ascii?Q?5sSnj5bFHjtjq59xs33qy6wRIC6x2cEbrLUnSn6w+aCry5mvwEiuPxU0ZzT8?=
 =?us-ascii?Q?oJjN558Ib2O2rfh2o2oFGIhhSkMer5VGlpORI6VaQ1U7aMV4hiYpHCgIcbKX?=
 =?us-ascii?Q?d0m4pMlbmvya2NVOXVJ8gCIIJhq3nqQFCF9MhsEwBGuFacj3lq11okRBq0mE?=
 =?us-ascii?Q?PRHEusARR+QpSOGE9MoueA78jKjheX4q4/a0VUK3OuD9D8tEnk+37ezWGes4?=
 =?us-ascii?Q?RJIrZJJPgswTO1pui7zY+NrItU/GY1u7GqGwGlWN013b2eO1RMQ1cStiVmUE?=
 =?us-ascii?Q?M7XkL4PWPBF6IXF+7unkhflHS8gwK2zpTlaeMneJToWgwZikexzutdTiH+8k?=
 =?us-ascii?Q?5tWtzeG1POMv7GEW1UD3k4k6Lp5YEgQkqnaWhMfENec9DPinJyi/ZxwNLqvY?=
 =?us-ascii?Q?TDgh+h7cTFx0oP9lZSsg3RzMlimssapYdLE8I1FRS7xRmRppUySWnDQGcilC?=
 =?us-ascii?Q?UC7fNL3fPxI7dqtKqjskorG4nTVWKFIV61nDW5huJMlO05j+dxE615xdcwZa?=
 =?us-ascii?Q?pJfgsJEbHWDOQl/56kL2fQE3xlnw6VjErLXXQpsfUX0ixp9HQceDOIIpm9YR?=
 =?us-ascii?Q?k+2B9FquXj+WLUZDeKS4Gt0NlMA/jV4fceGjOuDI1Dei6XHXQ23A?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f944793-9a6e-4e25-3799-08df574e0237
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:14:26.7848
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DFhS0ZvEqyCwaLolztDRUvUefPKhl1faKe07Sk7OtKVGSp8ktPeDe75WgCw8BLdvSzuoeLnOcNBhLne5HaIMfZ0z/lircZOzh6+z7Q/e7z5gf86XbOfb5pq0g4HIMZE4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB935602
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Previously, ntmp_vft_add_entry() set the query action to 0, which meant
querying all information about the entry. However, this is unnecessary
because we only need to get the hardware-assigned entry ID. So the query
action is changed to NTMP_QA_ENTRY_ID.

Therefore, the Add operations for the IPFT, FDBT and VLAN filter tables
share the same logic: pack the request, issue the "Add then Query"
command so the hardware-allotted entry ID can be read back, and unpack
the response. Three separate functions open-coded this identical flow.

Add a generic ntmp_add_entry_by_key() helper that takes the table ID,
the update-actions mask and the access method, and convert
ntmp_ipft_add_entry(), ntmp_fdbt_add_entry() and ntmp_vft_add_entry()
into thin wrappers around it.

With the Add path moved out, ntmp_vft_set_entry() no longer needs to
handle both commands. Turn it into a dedicated ntmp_vft_update_entry()
that always issues NTMP_CMD_UPDATE, and drop the now-redundant command
argument. Also the entry parameter in ntmp_vft_update_entry() is changed
to const.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 252 ++++++++------------
 include/linux/fsl/ntmp.h                    |   2 +-
 2 files changed, 105 insertions(+), 149 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index fcdbcdc2c5481..5d45de0f32550 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -904,6 +904,73 @@ static int ntmp_query_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
+/**
+ * ntmp_add_entry_by_key - add a new entry to a table by its key element
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry: the logical entry data to be packed into the request buffer, the
+ * hardware-allocated entry ID is read back into it on success
+ * @ua: update actions applied to the entry, 0 if none
+ * @access_method: how the key element is matched, either NTMP_AM_EXACT_KEY
+ * for tables matched by an exact key or NTMP_AM_TERNARY_KEY for tables
+ * matched by a masked (ternary) key
+ *
+ * A generic helper for tables that add a new entry by its key element. The
+ * entry ID of such tables is allocated by hardware, so it packs the entry
+ * data and issues an "Add and Query" command over a CBDR, so that the
+ * hardware-allocated entry ID can be read back and unpacked into @entry.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_add_entry_by_key(struct ntmp_user *user, int tbl_id,
+				 void *entry, u16 ua, int access_method)
+{
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
+	union netc_cbd cbd;
+	void *buf;
+	u32 len;
+	int err;
+
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
+
+	/* Request data */
+	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID, ua);
+	ops->pack(entry, buf, access_method);
+
+	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
+	/* The entry ID is allocated by hardware, so an "Add, followed by a
+	 * Query" operation is required to retrieve the entry ID from the
+	 * hardware.
+	 */
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id,
+			      NTMP_CMD_AQ, access_method);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err) {
+		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
+			ntmp_table_name(tbl_id), ERR_PTR(err));
+		goto unlock_cbdr;
+	}
+
+	ops->unpack(buf, entry, true);
+
+unlock_cbdr:
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
 int ntmp_maft_add_entry(struct ntmp_user *user,
 			const struct maft_entry_data *entry)
 {
@@ -1023,51 +1090,9 @@ EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 int ntmp_ipft_add_entry(struct ntmp_user *user,
 			struct ipft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_IPFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	u32 len;
-	int err;
-
-	ops = ntmp_get_ipft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Note that NTMP_GEN_UA_STSEU is used to reset the statistics of
-	 * the entry. The STSE_DATA is not present in the request data for
-	 * 'Add' operation.
-	 */
-	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID,
-		      NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU);
-	ops->pack(entry, buf, NTMP_AM_TERNARY_KEY);
-
-	len = NTMP_LEN(ops->req_ua_len, swcbd.size);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_IPFT_ID,
-			      NTMP_CMD_AQ, NTMP_AM_TERNARY_KEY);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
-			ntmp_table_name(NTMP_IPFT_ID), ERR_PTR(err));
-
-		goto unlock_cbdr;
-	}
-
-	ops->unpack(buf, entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_key(user, NTMP_IPFT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU,
+				     NTMP_AM_TERNARY_KEY);
 }
 EXPORT_SYMBOL_GPL(ntmp_ipft_add_entry);
 
@@ -1099,50 +1124,8 @@ EXPORT_SYMBOL_GPL(ntmp_ipft_delete_entry);
 int ntmp_fdbt_add_entry(struct ntmp_user *user,
 			struct fdbt_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_FDBT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	u32 len;
-	int err;
-
-	ops = ntmp_get_fdbt_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID, NTMP_GEN_UA_CFGEU);
-	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
-
-	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
-	/* The entry ID is allotted by hardware, so we need to perform
-	 * a query action after the add action to get the entry ID from
-	 * hardware.
-	 */
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_FDBT_ID,
-			      NTMP_CMD_AQ, NTMP_AM_EXACT_KEY);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
-			ntmp_table_name(NTMP_FDBT_ID), ERR_PTR(err));
-		goto unlock_cbdr;
-	}
-
-	ops->unpack(buf, entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_key(user, NTMP_FDBT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU, NTMP_AM_EXACT_KEY);
 }
 EXPORT_SYMBOL_GPL(ntmp_fdbt_add_entry);
 
@@ -1413,17 +1396,34 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port)
 EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_port_dynamic_entries);
 
 /**
- * ntmp_vft_set_entry - add an entry into the VLAN filter table or update
- * the configuration element data of the specified VLAN filter entry
+ * ntmp_vft_add_entry - add an entry into the VLAN filter table
+ * @user: target ntmp_user struct
+ * @entry: the entry data, entry->vid is the VLAN ID and the configuration
+ * element data provides the values. Since the entry ID is assigned by the
+ * hardware, so entry->entry_id is a returned value for the driver to use,
+ * the driver can update/delete/query the entry based on the entry_id.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry)
+{
+	return ntmp_add_entry_by_key(user, NTMP_VFT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU, NTMP_AM_EXACT_KEY);
+}
+EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
+
+/**
+ * ntmp_vft_update_entry - update the configuration element data of the
+ * specified VLAN filter entry
  * @user: target ntmp_user struct
- * @cmd: command type, NTMP_CMD_AQ or NTMP_CMD_UPDATE
  * @entry: the entry data, entry->vid selects the VLAN filter entry and
- * the configuration element data provides the values
+ * the configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
-			      struct vft_entry_data *entry)
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  const struct vft_entry_data *entry)
 {
 	u8 version = user->tbl_ver[NTMP_VFT_ID];
 	const struct ntmp_tbl_ops *ops;
@@ -1447,70 +1447,26 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
 	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
 	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
 
-	/* Request header */
+	/* According to RM, the response data for the update command will
+	 * contain a STATUS field, even though it is a reserved field for
+	 * the update command. To accommodate future versions, the response
+	 * data length is directly set to resp_query_len, which is large
+	 * enough to store the STATUS field.
+	 */
 	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_VFT_ID,
-			      cmd, NTMP_AM_EXACT_KEY);
+			      NTMP_CMD_UPDATE, NTMP_AM_EXACT_KEY);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		goto unlock_cbdr;
-
-	if (cmd == NTMP_CMD_AQ)
-		ops->unpack(buf, (void *)entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
-}
-
-/**
- * ntmp_vft_add_entry - add an entry into the VLAN filter table
- * @user: target ntmp_user struct
- * @entry: entry data, the vid and the configuration element data are inputs.
- * On success, entry_id is set to the hardware-assigned entry ID.
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_vft_add_entry(struct ntmp_user *user,
-		       struct vft_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_vft_set_entry(user, NTMP_CMD_AQ, entry);
-	if (err)
-		dev_err(user->dev,
-			"Failed to add %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), entry->vid,
-			ERR_PTR(err));
-
-	return err;
-}
-EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
-
-/**
- * ntmp_vft_update_entry - update the configuration element data of the
- * specified VLAN filter entry
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->vid selects the VLAN filter entry and
- * the configuration element data provides the new values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_vft_update_entry(struct ntmp_user *user,
-			  struct vft_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_vft_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry, vid: %u, err: %pe\n",
 			ntmp_table_name(NTMP_VFT_ID), entry->vid,
 			ERR_PTR(err));
 
+	ntmp_unlock_cbdr(cbdr);
+
 	return err;
 }
 EXPORT_SYMBOL_GPL(ntmp_vft_update_entry);
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index ec5fb48b90fe8..decdb1da4b1b1 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -311,7 +311,7 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port);
 int ntmp_vft_add_entry(struct ntmp_user *user,
 		       struct vft_entry_data *entry);
 int ntmp_vft_update_entry(struct ntmp_user *user,
-			  struct vft_entry_data *entry);
+			  const struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
 int ntmp_ett_add_entry(struct ntmp_user *user,
 		       const struct ett_entry_data *entry);
-- 
2.34.1


