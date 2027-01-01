Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8838F606A688
	for <linuxppc-dev@archiver.kernel.org>; Fri,  1 Jan 2027 14:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eJd7tGB0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k15Yf1gDYz308Q;
	Sat, 02 Jan 2027 01:20:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798813206;
	cv=none; b=Wz7gDC+ng4cB2sp10I4rwP/apqo8RKG26jmRpj4kKxNE7pBLFv/gRi7BpKJL+pf/J0GWr+y74s0VvI4eqAhc/I7fX3FSDiy8N+tRI6TWdt3sQlT0YAlVKCsYgNunWhg5LadSt7NbrDNtqLwowMX7JGzymUiP4rfmq7je/yV2dkFgjj3Mc7vTnxKI5+sbub8Eb1mE2FS7YOqUxXiZtrwRDXrF/TwaMJfQs9ynZIxn1QX/cGzn77yk1Tp57HhZB2oYUBYuiAxonTWECTQsQpSa0A+RdU6pyI3lLRFF8Oc13qv/0c3ybVCY40hGNLoVXKlwmTDM+quUzaY01PLieQ4Kcw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798813206; c=relaxed/relaxed;
	bh=cdIwTOfMoSfWI1n6JlG+OZsbmxGeBe9HWRvnVZkJFO8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Evyt6QP7q2n0xBCdlWBcHCix4yq5CWxutBZcii7X1wX8TXZNwC9jKO7E0saYMjwe0C+t2I7wTQdXnIOooVfjCwlQbdZi6L9MMB+kpC2uJkUrLrLoAfdud1xNUdufn0NnyTUdhdp3JpL6Ld7KF3VjaRZorrZq0obW3JMTs8K8haa5ETszLL3YfTc7szMnr49dW/Mi91WzaH3O0NAx1IcSV2TYJ3xkTI2JA720GVersoV8xvdj8z08wYt5kimyVqMH0rwmycabRqwaF0q6N1jll9b6anOs1jdhWwl9RzBGjWD07dCpPI0ly6k+FYRIDlhmwlV6q7vNhh+bx3rODbDmTQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eJd7tGB0; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eJd7tGB0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k15Yc5XjRz2yl0
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 01:20:04 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701B0Vsr3709224;
	Fri, 1 Jan 2027 14:20:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=cdIwTO
	fMoSfWI1n6JlG+OZsbmxGeBe9HWRvnVZkJFO8=; b=eJd7tGB0Z1jxB4oV+xwUgG
	BYbliKcj3g7KgVzvmfD9d9Knl98EmfbEWNS6Hj5FJ9lD18eXS6o1s9u8VS26JrRs
	S0ewu7Vfb0D6J/KkmCEFTrcAb3oxR2aFL2XtZNMyj9xqO3bsbLeZTgvKMXl/cJHe
	nEQD5h89PnjlKwbmlTGj8TLgNOuOFszXrHDqqMP3aekINpYWdxxnPQ6jMi9G6S2T
	iXhJHyk6U02Ondrkvcfklj6IDf1rLi4ZX5+6v/iDBsLCRGL0AKDy8fQCzINySAsc
	v7QYnj2b6f4fh6juD4Lvde1hdKNo0u2jpA0s1E06C932wqRgEuO88iVJ+gLd++kw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30j5byh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 14:19:59 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 701AnKMV2116159;
	Fri, 1 Jan 2027 14:19:59 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpqusdr0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 14:19:59 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 701EJwFV30081728
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 14:19:58 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 66C1B5805C;
	Fri,  1 Jan 2027 14:19:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A54DB5805A;
	Fri,  1 Jan 2027 14:19:56 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown [9.39.27.61])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  1 Jan 2027 14:19:56 +0000 (GMT)
Date: Fri, 1 Jan 2027 19:49:52 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev, linuxppc-dev@lists.ozlabs.org
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH v4 4/4] KVM: PPC: Book3S HV: Refcount VPA L2 latency
 counter enablement
Message-ID: <aze1mNOAPiEEtFhg@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20270101131508.215467-1-gautam@linux.ibm.com>
 <20270101131508.215467-5-gautam@linux.ibm.com>
 <sashiko-outbox-294741@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-294741@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1NSBTYWx0ZWRfX3o1N/SRy6XUD
 zFA1nDXky5abMQhx071haJhquDs2ydvXoyrZosUicvtmPe/Y5jTj2/Vw+On/KpsTAJa6/VpfmDW
 J0pqTk3bcGSFKfXAJzivL70U+MwNOLU=
X-Proofpoint-GUID: gRQpvOnt7YIytVLOMCZHRWStZ2PiY6Na
X-Proofpoint-ORIG-GUID: gRQpvOnt7YIytVLOMCZHRWStZ2PiY6Na
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1NSBTYWx0ZWRfX/1leKNGkkZqI
 hhqKnF2h5MeS5bc6YThQIxy7jTrxgU19M+NEqxy2eDF/l4+FUwJjBPCUdtA8TRRIugmtjA20Vi7
 u9KWgOA5ByijJWDzEb1VlzdCAMQU+WgR0Kf9kV4eD85AFdVU5TN5F9OSTibZrnlmvWiP/3UhM6G
 CbhTbY60qorQlquoPbjrOcLqhRk3g2xFcrEBy77WEjiQKfJteYM5vmKmYM2xWsKbgEKIs6Ih8bz
 +TmgV0Mc9uwBcDGgufLwQ88MNDOMl5+Ks6E9pkUUN+BJcg9JLpPHaoAsPx4I186lrBvT06x9NHA
 jVziK8hfYjGPgjKTg/yweip5nvcxOafnmjAXhk4h0ELiN1Gr5FhqMGmVFlmjzNDLogAnFUPctIK
 TBNu3DDHpZUiVgVTLuHYGTRJzJol/LetjNKe3d24Fct5nIwogpXT3+herBW/yQxqBVvoBLHPCB8
 hPeuaeN0NAR4RpPCaGQ==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b37b610 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=8nJEP1OIZ-IA:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=c92rfblmAAAA:8 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=H_zZRYI2jXuuNcyQcTYA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010055
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 01:58:54PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: PPC: l2_counters_ctrl refcnt imbalance across DLPAR CPU
>   hotplug
> --
> 
> commit c583fe0890814e20d582a7572b70b12e797241f2
> Author: Gautam Menghani <gautam@linux.ibm.com>
> 
> KVM: PPC: Book3S HV: Refcount VPA L2 latency counter enablement
> 
> This commit adds per-CPU reference counting under a per-CPU raw spinlock to
> kvmhv_set_l2_counters_status(), so lppaca_of(cpu).l2_counters_enable is only
> toggled on 0 <-> 1 transitions.
> 
> > diff --git a/arch/powerpc/kvm/book3s_hv.c b/arch/powerpc/kvm/book3s_hv.c
> > index 42848ddefb569..fbda3434b3cd1 100644
> > --- a/arch/powerpc/kvm/book3s_hv.c
> > +++ b/arch/powerpc/kvm/book3s_hv.c
> > @@ -4143,20 +4143,39 @@ static DEFINE_PER_CPU(u64, l1_to_l2_cs);
> [ ... ]
> >  void kvmhv_set_l2_counters_status(int cpu, bool status)
> >  {
> > +	struct l2_counters_ctrl *ctrl;
> > +	unsigned long flags;
> > +
> >  	if (!firmware_has_feature(FW_FEATURE_LPAR))
> >  		return;
> > -	if (status)
> > -		lppaca_of(cpu).l2_counters_enable = 1;
> > -	else
> > -		lppaca_of(cpu).l2_counters_enable = 0;
> > +
> > +	ctrl = per_cpu_ptr(&l2_counters_ctrl, cpu);
> > +	raw_spin_lock_irqsave(&ctrl->lock, flags);
> > +	if (status) {
> > +		if (ctrl->refcnt++ == 0)
> > +			WRITE_ONCE(lppaca_of(cpu).l2_counters_enable, 1);
> > +	} else {
> > +		if (ctrl->refcnt > 0 && --ctrl->refcnt == 0)
> > +			WRITE_ONCE(lppaca_of(cpu).l2_counters_enable, 0);
> > +	}
> > +	raw_spin_unlock_irqrestore(&ctrl->lock, flags);
> >  }
> 
> [Severity: Medium]
> Can DLPAR CPU hotplug leave ctrl->refcnt imbalanced now that
> kvmhv_set_l2_counters_status() requires paired enable and disable calls per
> CPU?
> 
> kvmhv_counters_tracepoint_regfunc() and kvmhv_counters_tracepoint_unregfunc()
> still iterate for_each_present_cpu(cpu) without CPU hotplug exclusion, while
> pseries_add_processor() and pseries_remove_processor() mutate
> cpu_present_mask on pSeries LPARs.
> 
> If a CPU is hot-added while the kvmppc_vcpu_stats tracepoint is enabled and
> vpa_pmu_add() takes a reference on that CPU, unregistering the tracepoint
> visits the newly present CPU and decrements ctrl->refcnt to 0, prematurely
> clearing lppaca_of(cpu).l2_counters_enable while vpa-pmu is still active.
> 
> Conversely, if a CPU is hot-removed while the tracepoint is enabled,
> kvmhv_counters_tracepoint_unregfunc() skips it and leaks ctrl->refcnt,
> leaving l2_counters_enable stuck at 1 across re-addition since vpa_init()
> does not clear it.
> 
> Since smp_setup_pacas() allocates lppaca_ptr for every possible CPU at boot,
> using for_each_possible_cpu(cpu) in both tracepoint callbacks would keep
> per-CPU refcounts paired across hotplug.

DLPAR operations are not supported on an LPAR with KVM enabled. So this
scenario will never arise.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20270101131508.215467-1-gautam@linux.ibm.com?part=4

