Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F88606A337
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b2BRgYC7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtbyx0TQJz30Yb;
	Tue, 22 Dec 2026 11:46:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797900361;
	cv=none; b=SWeVx9HBmLHWmxTGPSkwui6vwyeWEiRbiOFrWhPeGME6pFicFWQ3ioFXj4mHBukU5S8JIQ6ocTo0IHBp58VWujOizMFkgmkSPMKrqgKSy9CbtUAWiIIIR7SMmxdpVKuvpdQg2EuTlkeRdPAMfLtuwo537MvCcC9HKDLcuQMAO0pX0eId/UbuYWiW28aW+/Wu4YHXfegzFxJflo4rTCsHd2h8tDFpEarFytuiJaMnU58QCfK/8NnyDsCGg/vokvXTKKWg+LC0peKETEkRkEFog+1/9It+kO/KQ8p7pl3c4AKNRihQZYGw6kSTuKOZANSamTyXSsXacnSi7rQsZS6lFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797900361; c=relaxed/relaxed;
	bh=nqR8izVTdWyV7zyJU+C40GocEbYPbDPAU/Lvf0w0S1o=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=h1t9kDlbaNma0Y6bMz2/4u5xEXdywQKgAMCS7bGDu1HRk9+ymRssGvxK+pxko7D6mZeUwwwtc08dCes4a9AZBHwIX7ipb2i3QoCBV57HIA8oszckqb33pgHkVDkkxT/KGGkQzZN+rShcRmFXgrjl0/0ZWk8OQkWugW2Gk8RcXqbbWz6x3p37WkKzz05dGVNhczmIao+R6HjrwUCaC0oauF9C1EARiLofBK/qB1ve7V3HAMr2XbzvtvIkCQyjoU8IkYNgVKLTuHKC4tkr/xouooJ2EWabhSuHZJpD7zINOU3WZ3fP55DVqptQxkV4sVxvehUqh/JLmJqF5bWbqyNlcg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b2BRgYC7; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b2BRgYC7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtbyv57Cwz2ySY
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 11:45:59 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLK0AKP2649468;
	Tue, 22 Dec 2026 00:45:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=nqR8izVTdWyV7zyJU+C40
	GocEbYPbDPAU/Lvf0w0S1o=; b=b2BRgYC7wocgHqJLyIA+3RQKGzeXFSFIeFZQ8
	7rPAAZ3jYMbbLvLGpSEVpE0YDGw0eXSmCpJy3fKH+Q0mKgTCxjHyuLdRQ+9BwueJ
	F/ACb7vNx5iMYukl3f+t8TsA28DJF062L27k18synRZfLsLr5pcqd8E/r9NMyyC3
	MRdzxAYd9lKIq1yWaHN8Jgnlt/lDtAjb+w5DxQHQdjABaYiFMG1hratUA0MXdQuh
	Ypa1SEXwmE+09A/wJHuuUqUBSDvzrJx0lL2+AhuF7z5w5HO/3kI1Nn91dwJXwtQ4
	kZurYQnW3i33k/jWbzPWj0A50pJYksKQ6pX55yBWNkX9AoOXg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp53w2c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:45:49 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJnI9P816250;
	Tue, 22 Dec 2026 00:45:48 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgxsy7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:45:48 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BM0jkAw21561998
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 00:45:47 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8E04F5805F;
	Tue, 22 Dec 2026 00:45:46 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A48C45805B;
	Tue, 22 Dec 2026 00:45:42 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with SMTP;
	Tue, 22 Dec 2026 00:45:42 +0000 (GMT)
Date: Tue, 22 Dec 2026 06:15:40 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>, Nysal Jan <nysal@linux.ibm.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Subject: Re: [PATCH v2] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
Message-ID: <aynINAWpCpqSeYz-@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261219023909.859278-2-srikar@linux.ibm.com>
 <2d628a4c-cada-40f9-b9a2-bfca6bae0d41@linux.ibm.com>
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
In-Reply-To: <2d628a4c-cada-40f9-b9a2-bfca6bae0d41@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwMSBTYWx0ZWRfX4v/ZG2B1S08B
 5ChjZFbGbraqac2UzQ5XwS4nw86OV8+0wcAJI69HwhAaXdlrF4hjbMI0B1ZDdJHEEwerVtilJce
 pYTVwQcq7s2UcmolDpnchGIT5jsoy3I=
X-Proofpoint-GUID: xRNCVjytKl29KitCBtgVxspaQot9aqji
X-Proofpoint-ORIG-GUID: KNpSi8_IqpHqkahFKV-oSmonZ2bm1GVm
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b29c83d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=IXStJYOW4ieiCWx1w9gA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwMSBTYWx0ZWRfXyzjmmgTD2/1E
 2WXB57fGqpeEs30r67jnZEA8FVdfjN0BYnJO71IBLmixV89PxJ9k+Abr349iji9M61LIkvnc6LU
 5j3fdoRwWWO48nSvls33eciYmN5GnR2A0wKMBQBg55fBOW87Nk30gZOY/Bn0oevruRdG8ZPna8V
 wTQrkSkMSJJjzKXzX/B6OGnYAOwU7WhdsHJxhNzEoUot8MeZ7xZDYXFOM+C3g5V9UKa5Rs2l1dQ
 oVmaX9qUorEvDuAOFunDadhvxT6KSRDeWyf/VgizGBCiQTOi3gcTAZY3SHJ9bK15zgnfdURAWo4
 fGL2qw25iRxSBCKeFP76YcK2Nw/f9GzLUVUUntwr2+Y4o/OPI7HsSEus8Rgx2wVxZ5hRy3nz3cR
 Mp65YGfgZvDx+nc1qhc0RfnGGfGCuqjoRKQMjjVMc0OSERaRFanfLw1o/Zty+q3A+km26RfqGL1
 O8wYNpBy5/3NdniPYIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220001
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-21 19:21:59]:

> Hi Srikar,
> 
> On 12/19/26 8:09 AM, Srikar Dronamraju wrote:
> > In pseries DLPAR CPU add and remove paths, finds the logical CPU
> > corresponding to each interrupt server by walking cpu_present_mask.
> > Currently, the lookup starts from the beginning of the mask for every
> > thread.
> > 
> > Avoid repeatedly searching from the beginning of cpu_present_mask.
> > Remember the previously matched CPU and use it as the starting point
> > for the next lookup. Use for_each_cpu_wrap() so that the entire
> > cpu_present_mask is still searched if necessary.
> > 
> > This reduces repeated traversal of cpu_present_mask while preserving
> > the existing lookup semantics.
> > 
> > Also add few changes to maintain consistency like pr_warn instead of
> > printk, check for nr_cpu_ids instead of num_possible_cpus(), return
> > -EINVAL, if property not available.
> > 
> > Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> > ---
> > Changes since v1:
> > v1: http://lore.kernel.org/all/20261218054322.698886-2-srikar@linux.ibm.com
> > - pseries_add_processor() now returns -EINVAL if property is not
> >    available or or not enough length. (Shrikanth)
> > - Use pr_warn instead of printk for consistency (Shrikanth)
> > - Checks with nr_cpu_ids instead of num_possible_cpus() (Shrikanth)
> > 
> >   arch/powerpc/platforms/pseries/hotplug-cpu.c | 25 +++++++++++++-------
> >   1 file changed, 17 insertions(+), 8 deletions(-)
> > 
> > diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > index 640f52b799ab..7dd44acf9a26 100644
> > --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > @@ -220,9 +220,11 @@ static int pseries_add_processor(struct device_node *np)
> >   	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
> >   	if (!intserv)
> > -		return 0;
> > +		return -EINVAL;
> >   	nthreads = len / sizeof(u32);
> > +	if (!nthreads)
> > +		return -EINVAL;
> 
> The same check could be added in other three places.
> While there I was suggesting, to keep the code bloat minimal.
> 
> if (!intserv || !nthreads)
> 	return -EINVAL;
> 

nthreads needs len, and len needs intserv to be proper.
Trying for nthreads when intserv is invalid would be wrong.

> 
> Other than that, rest looks good to me.
> 
> Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

-- 
Thanks and Regards
Srikar Dronamraju

