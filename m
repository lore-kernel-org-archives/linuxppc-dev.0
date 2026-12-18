Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F030A606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 09:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nJmwmsJx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrMpz4pFGz3bZf;
	Fri, 18 Dec 2026 20:31:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797586283;
	cv=none; b=Zo6+GgrZUGw4rCqk6AmWvRl5qfZGsCH2A8/azlLBnaGQeKjVRUyoCOpMPPBaI6bGqUAxGLMqWmWcn3wL/rUXfN8cUOfmLaNIrMoHNBxDNAfKpRXjvdqf+RpZbKgQFrD/gitBVgrnwMNEY3Nz79fLfm8t/czAs05qblilfGSFtyN9WChsWDmWgixaq8b2SEpO3QtzbWSnnIwsTWBKtGywJyIAo1bX8Vsj+qE2UAMx7zs45D3xpIGJ3TI9qkHJUhGtN5YAQnZjpxksvEGyEwa/TVKsnYPH8gxdtENzLR8NG1V3wUSbUQB9cyRSC3cqXJFO/1nbCG9mjHHyZaxFcn8QnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797586283; c=relaxed/relaxed;
	bh=uYdzpeu6nHInLKXNitcmSVb4II10abRDMSveDqAImys=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=b/jSn5eJ6yuVSQV5OZMwkVrYF/+h+BslXJXt5ef49UUG0GaBi0FsivdgdBd90ikhzOLvv/pOlJL07f3/QnJ3AfX4sQL7snhfeEe3cPnH2xK0lWqwBmP6fGWpxJkxiTzcZwnH0jJ5MEmjwvpTEVzAuFv3NlW1IUdfUzPDvsLZ1cFdsdHfPXWkEYuSVeq4CDU8KLJjpnu8aMQPElm9VxuQV3mR1jHTQDV9o7voixD/gHwntnSCaQcDOuPDILrFhHCk2IuPYq78HPQhOhLa7+TNhUs51AfBJ0qGn8AuV/JYSJLEAHx3eo69QpnOaAxIV7DtK0qwIk0wmujk1OQD/sConQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nJmwmsJx; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nJmwmsJx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrMpy5JlCz3bWn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:31:22 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7UM1V3616971;
	Fri, 18 Dec 2026 09:30:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=uYdzpeu6nHInLKXNitcmS
	Vb4II10abRDMSveDqAImys=; b=nJmwmsJximk6qML2IEBk8eYcgC/blET3JOg3P
	zfV1NVfKRnInlQ83Vo89PKhVIz2VTXy/lRHSyZ1p5q2CXhl6NSrW2xd5q/50R3Et
	Znkf965VPaap7S9NKc7yz6RWnmTcNTjnPBc119oTL+BN0XH8Unu5QWRNc9J4mOij
	LWXnGKeZtsAuvtb4vnw4r579WwEnJ7GyBrdsJr7AKi4d+TKCn/mWbeNMJxtP6i2L
	qySS+EPN03FiIhY28gLikxtLLRBPrErpQS7nDuqW+BqX7tf6pr4tsV/LlQaUdPcf
	weCdxxOeTyQ/LpqNygzKgx1VAlxBRscovju60tL0+F03zkcJw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg72rs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 09:30:14 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7YPiW3846101;
	Fri, 18 Dec 2026 09:30:13 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmbh04v7e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 09:30:13 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI9UCBU18612912
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 09:30:12 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 958D458064;
	Fri, 18 Dec 2026 09:30:12 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4ACB258063;
	Fri, 18 Dec 2026 09:30:09 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with SMTP;
	Fri, 18 Dec 2026 09:30:08 +0000 (GMT)
Date: Fri, 18 Dec 2026 15:00:07 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Nysal Jan <nysal@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
Message-ID: <ayT9H6VBW5hT7O46@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261218054322.698886-2-srikar@linux.ibm.com>
 <eacc7d19-e3cd-4596-99de-1ff8d628491c@linux.ibm.com>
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
In-Reply-To: <eacc7d19-e3cd-4596-99de-1ff8d628491c@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: C-Z372obVzymNaFHEMe4hFtMuSvxDdAl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXxtPkPZQt3XCg
 W8hbuvRxHBSW25PQAj08Rq+z2V1mkfkSEnTlUDO4XAvXxjlMlZN1UXTZ6ogwsv1O+GfeKYxj1Lt
 1GBsVmU9h1jcGK8GJCm/321n8/nd8dk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX1dsmr/tEkRcC
 WuhtCPGXNThVYAYC6Mm52Q49ITBfiTjr/U0GfKEo0o2aWdF3Mn6O38SET+LNoxVuggO4JN/3yg8
 UfBTEIp3xvXkEvw7nt7JLjGcsWHlDoIbHAeBJT1dxci51bE5m6IRWZe99K8FCdPPpyrHdbNcDS5
 iXENHTshj05fz0Dy/cci7K2qlvgQIOHnMfWEGPZe9YBU1MjcuUCaeTHB+t3ZQ8nDfyuV3WBsBI7
 oU5EvEFUT+df9Vm64Q1AnQ196tdTaCTK0aRWp5tDR746cQv+z3+K5LSnREz3z6sQBAILegl/CPv
 AzSE2LlGVonTyQP27Mk28xUMjNRWka6atyiKrvk5EVTrzBhN8iJN24Os0lT7uHgAqw1GIvN2Pg/
 8OOlYUcyla00e+Hyl+ZQqjUUa2j8x7na/3O+mFe3STmtKYakSKl8yFahdVRIF7u/G/EpjCCEHuM
 R+/bP0GBlQH1CF+TIIQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b24fd26 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=89xSMx-uH4UmfYUJ2zoA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-GUID: mDAzL4fjnLQvIchH5S9g9Sz6vPwAiVJ9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-18 12:07:43]:

> 
> 
> On 12/18/26 11:13 AM, Srikar Dronamraju wrote:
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
> 
> I had seen this code path recently, as i said in this series,
> https://lore.kernel.org/all/20261214104354.200832-1-sshegde@linux.ibm.com/
> 
> 
> 3. powerpc method of finding present CPUs for DLPAR Add/Remove is inefficient.
>    It has cost of O(num_present_cpus * nr_smt_threads), instead it could
>    be O(num_present_cpus + nr_smt_threads) by finding the first cpu.
>    After finding the first cpu, it is always going to range of
>    [first_cpu, first_cpu+nr_smt_threads-1]
> 

> 
> 1. Introduce a new wrapper to get the first_cpu.

Are we looking for a wrapper that only returns the first_cpu of all the
present_cpus?

something like allocating a mask, copy present cpus, going through the mask
again and only having first_cpu per core,
For mask manipulation, I am not sure we can use cpu_sibling_map() because
cpu_sibling_map() itself may not be initialized.

If you are only at setting the mask, by iterating through all the
first_cpus, we will end up parsing the mask twice. once while construction
and once while in use. This is may not always a win-win situation.

So I am not sure if this is worth the effort.

> 2. Use the [first_cpu, first_cpu+nr_smt_threads-1] for the loop.
> 
Once we find the first_cpu, proposed optimization does something similar
since we cache the value.

> I think this will simplify the code as well as provide the optimization.
> what do you think?
> 
> > This reduces repeated traversal of cpu_present_mask while preserving
> > the existing lookup semantics.
> > 
> > Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> > ---
> >   arch/powerpc/platforms/pseries/hotplug-cpu.c | 13 ++++++++++---
> >   1 file changed, 10 insertions(+), 3 deletions(-)
> > 
> > diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > index 640f52b799ab..c9a35c10f4ab 100644
> > --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > @@ -300,6 +300,7 @@ static void pseries_remove_processor(struct device_node *np)
> >   	int len, nthreads, i;
> >   	const __be32 *intserv;
> >   	u32 thread;
> > +	int start_cpu = 0;
> >   	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
> >   	if (!intserv)
> > @@ -310,9 +311,11 @@ static void pseries_remove_processor(struct device_node *np)
> >   	cpu_maps_update_begin();
> >   	for (i = 0; i < nthreads; i++) {
> >   		thread = be32_to_cpu(intserv[i]);
> > -		for_each_present_cpu(cpu) {
> > +		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
> >   			if (get_hard_smp_processor_id(cpu) != thread)
> >   				continue;
> > +
> > +			start_cpu = cpu + 1;
> >   			BUG_ON(cpu_online(cpu));
> >   			set_cpu_present(cpu, false);
> >   			set_hard_smp_processor_id(cpu, -1);
> > @@ -334,6 +337,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
> >   	int len, nthreads, i;
> >   	const __be32 *intserv;
> >   	u32 thread;
> > +	int start_cpu = 0;
> >   	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
> >   	if (!intserv)
> > @@ -344,10 +348,11 @@ static int dlpar_offline_cpu(struct device_node *dn)
> >   	cpu_maps_update_begin();
> >   	for (i = 0; i < nthreads; i++) {
> >   		thread = be32_to_cpu(intserv[i]);
> > -		for_each_present_cpu(cpu) {
> > +		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
> >   			if (get_hard_smp_processor_id(cpu) != thread)
> >   				continue;
> > +			start_cpu = cpu + 1;
> >   			if (!cpu_online(cpu))
> >   				break;
> > @@ -390,6 +395,7 @@ static int dlpar_online_cpu(struct device_node *dn)
> >   	int len, nthreads, i;
> >   	const __be32 *intserv;
> >   	u32 thread;
> > +	int start_cpu = 0;
> >   	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
> >   	if (!intserv)
> > @@ -400,10 +406,11 @@ static int dlpar_online_cpu(struct device_node *dn)
> >   	cpu_maps_update_begin();
> >   	for (i = 0; i < nthreads; i++) {
> >   		thread = be32_to_cpu(intserv[i]);
> > -		for_each_present_cpu(cpu) {
> > +		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
> >   			if (get_hard_smp_processor_id(cpu) != thread)
> >   				continue;
> > +			start_cpu = cpu + 1;
> >   			if (!topology_is_primary_thread(cpu)) {
> >   				if (cpu_smt_control != CPU_SMT_ENABLED)
> >   					break;
> > 
> > base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
> 

-- 
Thanks and Regards
Srikar Dronamraju

