Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6910606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 15:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=nlTSiHTI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkN9w3Gj9z2ySW;
	Wed, 09 Dec 2026 02:27:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=fail smtp.remote-ip="2a01:111:f403:c201::3"
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796743620;
	cv=fail; b=gZdE8vR3XbwGDI8AskUNvsjvvcKXoZ8RJpGJPoEURf0APps4mioem7LMNIzXyCWi0vmhrB/AgYd/wECp+mKxr7GLG46zYiO0L7aLB5vYrL/4sNzG5p6FPr/SPGhBY3B9FHimmrgg6Dsmt44tBcwh7UG+5Ym6SWTp7WapFKpEEtziO2j6cA+tcnCEvT9g0biLaiLrnxtvBeTTUIFy2bvNVYvEzH/Zw4urceaeU05emDAwdi8pFyggDdUjrpp13Hrrlpi2KRMpZMfxrKf4Tadp7rOwWUDm5CTEQJif5ilyG9gHCJ6oCwg/IIXqJ1xQioF2GMusrEwKyd7cvk5D8vqtpQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796743620; c=relaxed/relaxed;
	bh=ZohO9YykI180kbN9ocki3jRRs2sLcIaatUooYdANiIQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=eNAtfd58FC0OYjBOrB1GU8ZLy9O2blv/fN9FbsxrT9uJkrWRziWakHF/5ak6q6lv8Ep38XtT5bdfc3LJDfIkMO0xRjLqAT9HeN3DiMq7oJ+tQvQ6u/P4jd0wudfSNd4N0UMPdZ+zZWHjfHFV1otW3Gk+LsSvDHOs/XQZjBi5ROvPZ1flJf+tz0XAWdPKJR50nt8DYlujjCj8J8edwsbrUFOMxFKgSRvofrmuJsGj4jaNkt9xohgZegIw+OD50vSZzG26mKN2ft4vIFFzFQTgrOeDhahz5MCeFvdEEpuPrNoeCUDv4V7cW7KgcG/XFgJKwvWLwr0xdBs5BwFYW3u4Jw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=nxp.com; dkim=fail (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=nlTSiHTI reason="signature verification failed"; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::3; helo=as8pr04cu009.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=fail reason="signature verification failed" (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=nlTSiHTI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c201::3; helo=as8pr04cu009.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org)
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkN9v4fRnz2ySH
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 02:26:59 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ya1L+2n3BF3HqSbjlcEVC/6vfJeiPQMRFppgDCRU5Rbmaqsz3HMEKnbN146lgB709Rjv/2L7JvbnT7azDKR9XtBhhhclJ0/C4QwxqqaSFfbZLHy1Fhq1VZcF0O6ZGIEBceOxNouEwGswhJvFXZPE9oxluWTQT6ho4Za0VUQjxfY7V5c3NPu8A5XSFVar+nMiALSzLUYIDnF/6cI7NQtmH5Z9Sv7+51z16Xa0kYhPqUEE7TnIhFWUvNgQT0zLrIxkVsb15ZhMKOwlgIH/cSDniiodAnm+Er7N52+m3YaejLNna6jQeQSy/gp5Tn+cPh/FrtN8n/bx7bPTKegvHpkULw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q1f/xpizz6NQdFMawNsnWOKziaXdiJU51UtjUyd3WcA=;
 b=XyY2aJVqm6CoqoKs2z23DAzkqdRnJsjXxrEREcLQrOgnFgzik3wkbuipZVPl8bsLgr32kz/4SBu3GQjHYp6OepLTlIMH1/YVTXds9UseINgEDI0eF25P1cBl4e4I4aWnzMzBz7qz+59fnSf22mYeTJfh2NEHVKI6ObBNpDTNOtP5GbyTaqbniByPIno8PTKw5DXsWXYjpqSTkXEyGG4DsXyauPUnJ5aFTvCmdTpLw/5OHNgeKSOIAPctlZo4Nu5naI0bektVn42rty8PTqQ+C8qA8Jo4JKv78Ofpn0a1XJLXWhLEsHKs+9bsIZHGEJdNweNPuior6grhqYX3Falujw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q1f/xpizz6NQdFMawNsnWOKziaXdiJU51UtjUyd3WcA=;
 b=nlTSiHTIW5j3lDMMF8h3+2KEpgiDu3JPYkflZGOawRJeSWdVC/6NazVoKs9Y7RBViHJw/zvG1Q9ql9/3GaqwWNB+jqY6XIQW8Af7ocSnZLx9eyE5tVCR0izrbZ9jIk7QClJM7uwQKKDIWaMxk3n23sbgVq+FNfyxImsHcnHIKrxMDED9vfaFkNZKRs2lY+etSNz05Ff0rVZEGVGoRdgBj1zotOt6pcCSoNi52vTwBhv8vEVFgmtYn1nLQoBsH6P0pU8Q3hT/HWxT6RHNRy/O+9Uk4a1faPbbhOiHtP6DiGGDrIFPNrxJl4Rjh9BJu07D6t+SnodBHEp12x1U/B32Ow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com (2603:10a6:20b:107::20)
 by AMBPR04MB12285.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 15:26:42 +0000
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6]) by AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:26:42 +0000
Date: Tue, 8 Dec 2026 17:26:39 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Anthony Pighin <anthony.pighin@nokia.com>, 
	Madalin Bucur <madalin.bucur@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, 
	Camelia Alexandra Groza <camelia.groza@nxp.com>, "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>, 
	lkml <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before
 enabling QMan and BMan
Message-ID: <axghkGCbqRfhIBko@lxl00025.wbi.nxp.com>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
 <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
 <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
 <axfUutZFkegEAACs@lxl00025.wbi.nxp.com>
 <abb8117d-a482-41f5-83a4-a2b54f1fd771@kernel.org>
 <axgbZ89BgK-8HrC5@lxl00025.wbi.nxp.com>
 <396d1016-0367-402d-bfc3-c8e6a6dbbf88@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <396d1016-0367-402d-bfc3-c8e6a6dbbf88@kernel.org>
X-ClientProxiedBy: AS4PR09CA0008.eurprd09.prod.outlook.com
 (2603:10a6:20b:5e0::18) To AM7PR04MB6902.eurprd04.prod.outlook.com
 (2603:10a6:20b:107::20)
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
X-MS-TrafficTypeDiagnostic: AM7PR04MB6902:EE_|AMBPR04MB12285:EE_
X-MS-PublicTrafficType: Email
client-request-id: b2bb3850-4e9c-4ac3-9211-632a5fe02f0d
request-id: 43712a6e-3b48-46c1-7e13-08df553fa962
X-MS-Office365-Filtering-Correlation-Id: 43712a6e-3b48-46c1-7e13-08df553fa962
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|19092799006|376014|23010399003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261022113327099003|261021121427099003|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	NyeSgfgw0Y0QwZoT87nah7ZCjs9YCPIHN1j2RPs4z3o9fMkbBpzelLLsHROmzaHDOmqlpDbJ6dw05wZnNp0PL3po7djCiKlkTkifgQYAt0EeqVl7/5Eg6nV/OheON8jjKMe6KKAYYuBRQ5nc5YNhwwF6D5OrJb4TGsgxvvfsxGldNpLIhCECm8EO1vbllJbS8IO3qXNGLjLwBxr2qhyeN4Jq3V63T/tvn6QcQPFCfEMD6CvbOb0koFVnN94CpLZV0E/x+EKXWcvnpamg5s9OPyhImxMmtaVQaco2F7Kg84Mw2FI/dK0TPuMES/UfMpsVYsmJtFFNC+pUuzx52UrBSfisYEnhFI7itgieM16JisEwhcwS7euNe0ez2izyx8+gs52jl95ObIESGTriy0GbyZu1BDyzV4yha+d7ug9ZCjJJOBz7r7upvlhEPKgzgI4xdAaMWg+Kd485XXiFHb6siZVgopkqY448QfD8ryhlYkwjiPfFwB1EuUHgwrl9pOBAuSJsRSXGU+w5judGABLbYMI+AodRhsLhuIN8AQJSlb6Z6dCgvqdGh28ae5n8273RrvC+MkF84lL/D+qydlS4N4L2BZHuVUBfuwng+QLToOhbLPI8z0Of30kghdnI8gmU35ZCFxkfYDT9uA3WDd6dPCILeSGuJyea6mNqM/4aKDA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(19092799006)(376014)(23010399003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021121427099003)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?X05sNrBoyWkDyczyNkjf9ZNEzufzqW61tNhLxv15+Vo0j25yyJFf9suBBd?=
 =?iso-8859-1?Q?WgTCXRnu87K62MoXPiKDIAZypd957BLdpBA/LZc1ZpDmphTZOqOjwnbggz?=
 =?iso-8859-1?Q?ZQQB3l5nAWG+1989v4vz2gfbvbzGmONj5z8S52NdCSrOTQpS+jRc4SnH0h?=
 =?iso-8859-1?Q?9yeCku1cVVyAa048lRzgVW3ejVqunj855tZ/KalTWrSqODHOS4CJLTg0I4?=
 =?iso-8859-1?Q?L8LaIM1sdvh39IUQ54fdKbnbsJzsDW1bIYBsARmWmQTKcselYxaxaJ8J3u?=
 =?iso-8859-1?Q?dOs9P3ee53/P232HMpDH2hTSw4GsoN0taIAVCRt6EbS5nzO7ikjAQ3nDVd?=
 =?iso-8859-1?Q?UQOnpovOuJ3tJSesOrJ+gZgeEWUr+kSQ+IdOZnVQzdcYUuHDIDFt0Nb2ps?=
 =?iso-8859-1?Q?WE38arbLEoOIlswTK9yF9ompiiem80+SMWb5pd8Oqw6y8wcX1uberCP+hs?=
 =?iso-8859-1?Q?lrCbI1yWJbpyzLxhAMcBv87MUuGOTpyyYONQI3cDuruAHmF5fEDsX37QaB?=
 =?iso-8859-1?Q?gYEj/DtLhT8beyn7o/tIg4BsxipKOE88vjP+X+bVM3F80u4QqUXKvArNkk?=
 =?iso-8859-1?Q?Lrpq6a6uU7IKXbpj8amSmlQ4PXcI7V4lvOx3OvU1XQCOfdVKg4WG7SIKK2?=
 =?iso-8859-1?Q?qsNwO0nSKEqJ334pyvqcjRPPy3ks/ByMdgxxt6AWzbPKAunMn/5WZFYmct?=
 =?iso-8859-1?Q?EYT91rE0wQDTIo9UBNL94TjRkAFhrlZYmuAgYm+q8kMOaDmHb+nqO3GBdb?=
 =?iso-8859-1?Q?TmskcNnoWRho1/DmuEiAuheQoBFiidX6rOb/Rrx996MTTq8XyAOvYOPCu3?=
 =?iso-8859-1?Q?eRRqeWq2yO6MY51QXAmS3azc9OmiUbXasJl1N4+BU3touh15cb1FyaAe6f?=
 =?iso-8859-1?Q?XqnnRO3QOC9gIDOtrgXtoMTJrUNB4VvByZRnrFA8rWpVqH20zUA2aoNIgX?=
 =?iso-8859-1?Q?luQmTTe1RvQpe2Joz1J1Rwvmt9pn24rAoRiAIDIgqNK0trJzKFMGwXGPnS?=
 =?iso-8859-1?Q?HY8zsviZlxYPDadacd41j1CGrSCkBcaIlssbso1w2dPPXVAPS/phX3bjse?=
 =?iso-8859-1?Q?bQ0YRHVgcqtPTAjOWVhqEBAcb04yp50EBp66AWbVZaI6BraMbZOJ9i5ZUn?=
 =?iso-8859-1?Q?SFFlCrKa0fFGQUZY5GewhLr8ypaoz1TnNuFARN6MVj/n/yrnZBJjfnARQe?=
 =?iso-8859-1?Q?/G3WIvTPuh5+LhPV6CmJ52MGk9jp+UL0Civ+VUQ8eAhkPrhxBRqgGXksDi?=
 =?iso-8859-1?Q?xfFglRD6+2xl+/jZ/0wjLVJE5oQWqv1GcH2WbSYJI37kobi5G48xrdr0wU?=
 =?iso-8859-1?Q?N/Je4PGaF++kDSQb9ni6rIWLYoECb96Z4jp5fthbmaY6dY78FgPrJXRaYl?=
 =?iso-8859-1?Q?eXU8KyQTOqq+AEBsO96/zmUvO4p+eyRG3KM+kk0eiVsFKxSU9LAw4tw8zl?=
 =?iso-8859-1?Q?/9/9Snn+KsCxaRp1WjTXsldrjPKIDmbMAZAqoinKWHKbTi0WcRvBHNGkgz?=
 =?iso-8859-1?Q?Ne6ssMiq2Wf61vyLP6NJJVReizC2aMco+sqM2h3CFgVKyhttUFlkDDGiVY?=
 =?iso-8859-1?Q?z08CSDdYe6HJv8J6c+q401SA79IuhP5fbAEzC0YI9C62bJzR3aFjGfVccj?=
 =?iso-8859-1?Q?FvjiSDXwI59Ysudm0XEnjQ5Ak3L6QOtorq6IEYOxPGxNkKOs3zYVnE8EhX?=
 =?iso-8859-1?Q?26o99gsb7hhjPl4Tk9JjzQAd84v+asu1TkxnNcbd1HUHCqz1XE0wRkfKbP?=
 =?iso-8859-1?Q?ok2ICNj7vI4TWuVKKSXlIJqGEujhZPdchJIg21fQzWuyi5ckCtruyRglMi?=
 =?iso-8859-1?Q?fE5CrLoq2w=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43712a6e-3b48-46c1-7e13-08df553fa962
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6902.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:26:42.3941
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5zb120KAW2U+84MOT9YAG7a4ZskHyQhj5Hpm3ypXwVmKrmrF8OXx6H6y4ZbdX+6VBGYpZle617leazo+vSlPdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12285
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 04:25:15PM +0100, Christophe Leroy (CS GROUP) wrote:
> 
> 
> Le 08/12/2026 à 16:12, Vladimir Oltean a écrit :
> > On Tue, Dec 08, 2026 at 03:59:08PM +0100, Christophe Leroy (CS GROUP) wrote:
> > > By the way, looking at all the discussion around this patch I understand
> > > that it shall not be applied as is to soc/fsl tree, right ?
> > 
> > Yeah, the patch is wrong and should not be applied.
> > 
> > > Summary I get from b4 adds a Signed-off-by yourself which I think is
> > > unrelated,
> > 
> > Yeah, this is because I pasted my own patch inline and b4 picked it up.
> > I've been told not to do that before and attach them instead, but here I
> > did it anyway because I was sure you wouldn't need to run 'b4' on it :)
> > 
> > > and I also noted you rejected the Tested-by: from Anthony, which
> > > is also weird.
> > 
> > Yeah. In context, Anthony's Tested-by could have been understood as
> > "I have a bug, and your patch fixes it", which is not proven to be true
> > and will take a long time to tell.
> > 
> > Given the time frame given by Anthony to reproduce the original problem,
> > what I can do is resubmit the bug fix anyway, without any claims that it
> > fixes his original problem (just the problem that's written on the tin)
> > and time will tell whether the two problems are one and the same.
> > Anthony can resend his Tested-by tag on the change for what it is. OK?
> > 
> > Then there's the other issue I was working on due to which Madalin CCed
> > me - QMan PFDR corruption - which is in the same state: I found a bug
> > which fits the symptoms, but testing hasn't fully confirmed that with it
> > applied, QMan PFDR corruption stops. I'll also bundle that up and wait
> > for time to tell, OK?
> 
> Sure OK for both, for second one let me know if you think it is mature
> enough for v7.5 or if you want it in linux-next for v7.6
> 
> Christophe

Regression risk is low. Worst case is it doesn't fix the problem. I'm
preparing the changes as we speak.

