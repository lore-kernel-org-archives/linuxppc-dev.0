Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA73606A330
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZX3dLFN6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGYK0Bh1z2yRn;
	Tue, 08 Dec 2026 22:13:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728404;
	cv=none; b=fifNbiRYfnZkkeJoWJOF8ARzlflyIng0++YdaBz6S4msZTJu90KbeW9mNKoAzOSCgZo9pltPAAZhv/UWK02bKaVsWYOLdanh+tczbBFYoz4j0ML758gsLxSTzDmVl5zRNgE/htP5G9qtG+SJXcqjEHZ4l2CO3egCn7qPUnObRuQ373mSncVuACrd6wHe4JYGUb4BYWAM7sLzwKIOfYF9Dw+5IMpxDmkky9eenKs5MHEiCw97aZLHCm+3JmKXoIoZg11i11uaIAjd8TWvaxgMV0vyYNW4lQDcLhyoatgzBfyB3uPffHMEnjd6qcztWBstkbyv+d9duT2Ub8kSaH3OXw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728404; c=relaxed/relaxed;
	bh=qG0FLr4XVJA0YNAMkXvvIABTvVFD3Y3/D9jGLI+S52Y=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=o0I2rhUhJTAp0O2qWrNoZUAxTWT4+4nKuPZfEhu32iNQLHyxf++wCyxNwRFchjiw1zpE/JpB+wBs86ZnTGx0nDyBt9Y4lMNLDziFRL+uCixWXP4ZGp+lX57iosADCJTJ0dfEKlm5DaaysvzdD0PkRC8i0IBV9hgKXyux2HTtTbhu7TO822z1WnySTcq92lGi2zSGsv7GaUwNJ/P6WTgSiDilcf/yWGAdmVcfncY8JgKVuyo8YTP+km57HnVQC2WNUL0tU3YoeawqSTItHtlX9UoMW76Pdl0lb8MrYfw6hvCAZSEoMsyb47bMrJjoxMMGkkUbAFy61S1F9dym2x6ZLw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZX3dLFN6; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZX3dLFN6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGYJ2WHcz2yRP
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:13:24 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUm783039979;
	Tue, 8 Dec 2026 11:13:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=qG0FLr4XVJA0YNAMkXvvI
	ABTvVFD3Y3/D9jGLI+S52Y=; b=ZX3dLFN63iP8XPNteHJ1AUutWqpuHTx8wW78p
	R2JCgIO+XxS0OHEU1NvsQUXewCAaKyoafKU6gtxmHtGJx6baz/FLD6xBxrh8rB4X
	pQDTYD5CQ0kACiP0V+V84Ajs4KQsOpnj8Xs2HW8YU0148FQr2PzG/11HgjPBHNW7
	O7/IN3wVG70kSpO+4sgSOjS3/MWrasv2LZCxtMOTldH3sOG+KhMdutyPxhA0gc5z
	pNuTuaG8h4QkMRuNF2IUoA6+HkJotmbfDnc+m1YILuF0JPW8eQCrVgxDn/Ae/sLf
	gu9AoGJs9AvakmedJnRDscWAmwKa7Y2b/0fRyPmAmEkPGeQMQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3ws9w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:13:02 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B883l4r1070783;
	Tue, 8 Dec 2026 11:13:02 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee280jku-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:13:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8BD0Xg30671474
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 11:13:00 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B22E258059;
	Tue,  8 Dec 2026 11:13:00 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B3AC158058;
	Tue,  8 Dec 2026 11:12:57 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with SMTP;
	Tue,  8 Dec 2026 11:12:57 +0000 (GMT)
Date: Tue, 8 Dec 2026 16:42:56 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/7] powerpc/numa: Allow coregroup detection when NUMA is
 disabled
Message-ID: <axfmOE2FEQ2r0Qtv@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-5-srikar@linux.ibm.com>
 <43101eb7-0e7f-40cd-a49e-c53b5aece66d@linux.ibm.com>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <43101eb7-0e7f-40cd-a49e-c53b5aece66d@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX1yFeuWkWOre8
 tkwKKlFH/vUOFi2YlSMKGCucV3M006ZLXM3XZAIXGac4CADze9JAPPHgUjjCmEjRQ1Lrp9RbKwE
 Zxog82B07ZgQyz6IE71p0MHbzwwAJTzPM2auX/nxgKz/7RPYxOWes2ilOv9qIOEoZRAu3LU75wn
 1R6FmZmoo9wfRQjyVLHtiUNo/0DdAO+OsPO9prooo8NG8yFOZqrWlDV0Ckisor+/0cqk73QqpT5
 ER0JhUkBHS0cC5pZlcjEGJL8LhUQp2Fw7Wrs5Cu7f478xZJ2aLTBTIvPnlO/8Qs7lGF3Y/wQDDG
 zKgKnF41eLobrzkTiQaKMnBlOdxcUGPp7eIvd8SsEQVUB1YPVEJ8vsH6dKu+nRMc+gOVOzZLygU
 DZmQDy9r0RF0s93xS4rX6FiIX22lhDfkrBhiwopXvhPuHrPkEXl/dPEXhMCigoGLjYxbLOL+YTh
 R3KG7eRgIoXD4n5VXAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX+wgiznzfwCy9
 sQTobUGxApK2KfBjppH7zYeItDlVnP4l3PjK+7egzQ+xrRoFxp3cCKz++ayUcsrOwVPmpJDViU0
 QvDPvd1nWy8riNwXogWvAlIckb4C+ic=
X-Proofpoint-GUID: qHVqV9dEp3MHBcZGzlFkShYYbIRw6sxW
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17e63f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=pJ0iGdfcf8OfQsJ2AsIA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: vilyqzUoiU6ii2Mj_7LKVL9m5sxzLwfS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-08 15:05:49]:

> 
> 
> On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> > parse_numa_properties() currently returns immediately when NUMA is
> > disabled, which also prevents CPU associativity from being parsed for
> > coregroup information.
> > 
> 
> Yes. This is good refactor. Clubbing it with numa_disabled was confusing.
> 
> > Move the numa_enabled check after CPU associativity processing so that
> > coregroup topology can still be detected. Keep node onlining conditional
> > on NUMA being enabled and return before processing memory and PCI NUMA
> > information when NUMA is disabled.
> > 
> > This allows coregroup topology to be initialized independently of NUMA
> > node topology.
> > 
> > Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> 
> Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
> 
> > ---
> >   arch/powerpc/mm/numa.c | 12 ++++++------
> >   1 file changed, 6 insertions(+), 6 deletions(-)
> > 
> > diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> > index 7cb37cb0c5db..ffdb07b995a8 100644
> > --- a/arch/powerpc/mm/numa.c
> > +++ b/arch/powerpc/mm/numa.c
> > @@ -925,11 +925,6 @@ static int __init parse_numa_properties(void)
> >   	const __be32 *associativity;
> >   	unsigned long i;
> > -	if (numa_enabled == 0) {
> > -		pr_warn("disabled by user\n");
> > -		return -1;
> > -	}
> > -
> >   	primary_domain_index = find_primary_domain_index();
> >   	if (primary_domain_index < 0) {
> > @@ -985,10 +980,15 @@ static int __init parse_numa_properties(void)
> >   		}
> >   		/* node_set_online() is an UB if 'nid' is negative */
> > -		if (likely(nid >= 0))
> > +		if (likely(nid >= 0) && numa_enabled)
> 
> You don't need additional numa_enabled check. On !numa_enabled case
> associativity_to_nid will return NUMA_NO_NODE (== -1)

Since numa_enabled is a kernel parameter, passed by the admin, why do we
believe associativity_to_nid() will return NUMA_NO_NODE? the firmware
isn't aware of numa_enabled construct right?

> 
> >   			node_set_online(nid);
> >   	}
> > +	if (numa_enabled == 0) {
> > +		pr_warn("disabled by user\n");
> > +		return -1;
> > +	}
> > +
> >   	get_n_mem_cells(&n_mem_addr_cells, &n_mem_size_cells);
> >   	for_each_node_by_type(memory, "memory") {
> 

-- 
Thanks and Regards
Srikar Dronamraju

