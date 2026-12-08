Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C88606A338
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hukTlVsw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGSg4cY5z2xSF;
	Tue, 08 Dec 2026 22:09:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728163;
	cv=none; b=MxN0r3tN3Zx6ti1JzaQ1CeJsgAhHJmz96/P7nohNJEEF5UrtXvlrCN4QZYQXYcpSTMwjwy5Uyy+nCjpDJFC6+S+hs/QpzuOEUVjRISPz4oYfdlaKwvVivdcXvpwq5Y/47RT08H+gZxnReJJzd6v4/X4a75ofOiNP940TtN+Ri0AgqDVUar5OHo+2o0H/S3yfhgqdIGAN4vTllgTgO8wffiZVo/g3sDc8iVlFgILEs5WAX9Aqk2MthCHHYChsTyv1ArJT2BNlC+VKshyaAoPBPSj5eENtiAyR0tjTrc+xXveuOF0tqv6wZGvojz7r0yUwPhjEG6bPoDsqQ6nz8mUwSw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728163; c=relaxed/relaxed;
	bh=VlwoUQfB0oVEPjBT/D+R6fDI/RTQ3pvt7yR2RKrQHHk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=OKvY9C4UFv/0OumZAuTEGngT1sitwElwqiAZUiSVep8u42KzqFAB8gI+wD0MSWJPXzxN35QH1UFUBr1MbjQw6HTj6svM/f37yibAVC6O7z+xwsmJRdB3Mp5h8gPz/YfsuBVP+mltIN3mkUvolvQAmDBtgGz0MK5CJtryFJ5YYkPHx20rzdoA987Bth37U09tMW5imEXEDip00F4cYfHhOjJ5mbAo+I5pzw4t0i8p1AjMRKKducCnotVnpQUcxgIdgh8fMX65ABiUjk/iAfO0+GpUiFA3CxiMFCZaZqWgvhN6Wk7HNQBgYS3u6wbOXSBGTr/MYltoF27HYUnGJZy8lQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hukTlVsw; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hukTlVsw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGSf4t6Bz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:09:22 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUtFK3040129;
	Tue, 8 Dec 2026 11:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=VlwoUQfB0oVEPjBT/D+R6
	fDI/RTQ3pvt7yR2RKrQHHk=; b=hukTlVswjlt3Yvt0QOjWfJkAcGHxkvAzeJqSj
	GoG4t7I7rrKxluo1/R7BU5qOgnAa6WW7pskbCo5m8B2QPSiqcc1XbPbGiPXu3mZA
	3W+O2aK3rw8bDw6pCslVLxy/2xFoHUUyRQymD2GgX7Bb6mBAZTCL4taADzNpugJV
	9EFn1J0d0jgY0K0z7XH70o3W7SO+nH2nv155I5vSDXKLIFqNuFD4iM4jic4es3W2
	V2Fhw1tsT5ANnlpeujlcI4TGTAX3WkrrBD6Mfydw+4WD6rqHoXO+LwQM7T1VuY7z
	YA06cmzvQBGKPYc/Eu/oEYM1OmghgdVqiMNaOGGko8gENHFpw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3wrnr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:09:03 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B883o6R1070832;
	Tue, 8 Dec 2026 11:09:02 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee280j1t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:09:02 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8B91o529491850
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 11:09:01 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 372D45808F;
	Tue,  8 Dec 2026 11:09:01 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BE73558064;
	Tue,  8 Dec 2026 11:08:57 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with SMTP;
	Tue,  8 Dec 2026 11:08:57 +0000 (GMT)
Date: Tue, 8 Dec 2026 16:38:55 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 7/7] powerpc/numa: Enable coregroup support for shared
 LPARs
Message-ID: <axflRzEuj3BHS2if@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-8-srikar@linux.ibm.com>
 <309d2a41-3950-49e8-9d63-198a31d61523@linux.ibm.com>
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
In-Reply-To: <309d2a41-3950-49e8-9d63-198a31d61523@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX3ZsQknCOioso
 DvRFwdL8s+QVbYyNRC7WfS2fH+BBEtYNQCvqrayowcNsY82LX7FskxhQr3irMPQjgxdIw/fz33B
 SOK0ZiGhqIJe3tcd4cBPtUXJZXOESzRPwiQqDkUQvhMh8nSzV6Gmxw2qkx9J+RXJzla/0CHVCp5
 mGob9MYXCcN7w+wV/3yDr1yQ/dfp+V4+YxkzNGmx+qt8dFQjUpUUonFKJv/925ryRQIq0Vopdup
 TXfpYgKdUn8mIGcQFThMJsYrOiZrLXq6OmR2MgCzCgdOjqM+tdGAqRkwDkXjG8K+wjn3lDChJh4
 sexz4thowVOIVBrPqancktnEbj/11NBQ7sfygKvyYA6m8xlHrDID4hsUDUG/97ylR9k93qiWc/y
 CeDfI3hJrKBMiaDZE7HFkuyfDsuO15ULobv5EhnOSh2knw25p646oCWZWKx9amxUO9q5jczQY3P
 e+vHu6UAlfOFAHymzow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX7EHTuura+Esg
 b3XTlM6rmg/u8CJwQ7CniyhMaJnwmsD/p09FceJx0Xw+WlYDYti7XlTdqoZGBbdSvF1RESMSCMC
 XIu/cTKiif+nbDsKZmegxy705ZZm5Uo=
X-Proofpoint-GUID: VXmJUlt_3s7VRq_Dd-7tuP8-ikpN3gjb
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17e550 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=O3uqx9musN3pvZKA9sgA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: GBr0aOG2lv8a2DXipGa1FrkLezHf_bsx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-08 15:22:04]:

Hi Shrikanth,
> 
> 
> On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> > Coregroup support is currently disabled for shared LPARs even when the
> > associativity hierarchy contains the information required to identify
> > the coregroup level.
> > 
> > The associativity hierarchy differs between shared and dedicated LPARs.
> > For dedicated LPARs, the hierarchy must extend beyond
> > primary_domain_index + 1 to contain a coregroup level. Shared LPARs have
> > one fewer level, so a coregroup is available when the hierarchy extends
> > beyond primary_domain_index.
> 
> Could you please give lsprop of ibm,associativity-reference-points
> and One of the Core's ibm,associativity to one can easily get the index stuff.
> 
> On Both Dedicated and on Shared LPAR.

Can be added but ibm,associativity doesnt exist for shared lpars as of
Today. 
We can add lsprop for ibm,associativity and
ibm,associativity-reference-points for dedicated. Since
ibm,associativity-reference-points remains the same, there is no point
duplicating it.

> > diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> > index fde79f34340e..2a5d94550dc0 100644
> > --- a/arch/powerpc/mm/numa.c
> > +++ b/arch/powerpc/mm/numa.c
> > @@ -890,12 +890,15 @@ static int __init numa_setup_drmem_lmb(struct drmem_lmb *lmb,
> >   }
> >   /*
> > - * Coregroup info is present in associativity property just after
> > - * primary_domain_index. In dedicated LPARs, coregroup info is present only
> > - * if primary_domain_index is third from the last or earlier.
> > + * Coregroup information follows the primary NUMA domain in the
> > + * associativity hierarchy. Shared LPARs have one fewer associativity
> > + * level than dedicated LPARs.
> >    */


We are already documenting that coregroup info follows primary NUMA domain.
It was part of the comment earlier too.

> >   static bool has_coregroup_level(int index)
> >   {
> > +	if (is_shared_processor())
> > +		return index > primary_domain_index;
> > +
> >   	return index > primary_domain_index + 1;
> >   }
> > @@ -918,7 +921,7 @@ static int detect_and_enable_coregroup(const __be32 *associativity, int index)
> >   	return -1;
> >   }
> > -static void process_cpu_associativity(void)
> > +void process_cpu_associativity(bool first_pass)
> >   {
> >   	bool vphn = firmware_has_feature(FW_FEATURE_VPHN);
> >   	unsigned long i;
> > @@ -947,15 +950,17 @@ static void process_cpu_associativity(void)
> >   			associativity = of_get_associativity(cpu);
> >   		}
> >   		if (associativity) {
> > -			nid = associativity_to_nid(associativity);
> > -			initialize_form1_numa_distance(associativity);
> > +			if (first_pass) {
> > +				nid = associativity_to_nid(associativity);
> > +				initialize_form1_numa_distance(associativity);
> > +			}
> >   			index = detect_and_enable_coregroup(associativity, index);
> >   		}
> >   		if (cpu)
> >   			of_node_put(cpu);
> >   		/* node_set_online() is an UB if 'nid' is negative */
> > -		if (likely(nid >= 0) && numa_enabled)
> > +		if (first_pass && likely(nid >= 0) && numa_enabled)
> >   			node_set_online(nid);
> >   	}
> >   }
> > @@ -990,7 +995,7 @@ static int __init parse_numa_properties(void)
> >   	 * init, we need to know the node ids now. This is because
> >   	 * each node to be onlined must have NODE_DATA etc backing it.
> >   	 */
> > -	process_cpu_associativity();
> > +	process_cpu_associativity(true);
> >   	if (numa_enabled == 0) {
> >   		pr_warn("disabled by user\n");
> > @@ -1463,12 +1468,15 @@ int cpu_to_coregroup_id(int cpu)
> >   		goto out;
> >   	index = of_read_number(associativity, 1);
> > -	if (index > primary_domain_index + 1)
> > -		coregroup_id = of_read_number(&associativity[index - 1], 1);
> > +	if (has_coregroup_level(index))
> > +		coregroup_id = (int)of_read_number(&associativity[primary_domain_index + 1], 1);
> 
> This means the coregroup id is always been at primary_domain_index + 1. If so, it would
> be good to document in that in comment. Earlier we were deriving it based on the associativity
> index rather.
> 

Please look at the comment above. If you want to add any other additions, do
let me know.

> >   out:
> >   	if (cpunode)
> >   		of_node_put(cpunode);
> > +	if (coregroup_id == -1)
> > +		return cpu_to_core_id(cpu);
> > +
> 
> It is inited with int coregroup_id = cpu_to_core_id(cpu);
> 
> It can't be -1 no?
> of_read_number return u64. if it exists I think this will have sane values.
> If it is possible at all, put a WARN_ON() here.
> 

The Firmware team had mentioned that if coregroup wasnt supported, they
would add -1  aka 0xfffffff in the coregroup field to indicate invalid
coregroup. While I have not seen -1 in practise. Its better to be
cautious. This check acts as a cushion.  Adding a WARN_ON here is not going
to help admin or any user. There is no action he can take, and the system
will continue to work seamlessly without it. It will only adds to their
anxiety.

> >   	return coregroup_id;
> >   }
> > diff --git a/arch/powerpc/platforms/pseries/setup.c b/arch/powerpc/platforms/pseries/setup.c
> > index f29e7547c995..fd8163200b97 100644
> > --- a/arch/powerpc/platforms/pseries/setup.c
> > +++ b/arch/powerpc/platforms/pseries/setup.c
> > @@ -874,6 +874,12 @@ static void __init pSeries_setup_arch(void)
> >   		if (lppaca_shared_proc()) {
> >   			static_branch_enable(&shared_processor);
> > +
> > +			/*
> > +			 * Reprocess CPU associativity now that the shared
> > +			 * LPAR hierarchy can be interpreted correctly.
> > +			 */
> > +			process_cpu_associativity(false);
> >   			pv_spinlocks_init();
> >   #ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
> >   			static_key_slow_inc(&paravirt_steal_enabled);

-- 
Thanks and Regards
Srikar Dronamraju

