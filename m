Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABA2606A687
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mJ74VGqv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkCFn0tjBz2xLf;
	Tue, 08 Dec 2026 19:44:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796719485;
	cv=none; b=T6VBuyy1dL1Qj+/BBGx6ewzfaez5NCRHKvl4+ccLN8LcrmcmyEtZZG3b7mPM5PY0kLEw+vay2WRnR6xvp67QWC9YaVilG1zk+QYn2FZ3pwJnkk5/Cs8FBozxDTRkVOZ1mEY84QyvUcFpWpwCEzyLURkHjIZIv1cq3LXFWkUyDoOu1DQqpuxo0o6sDZKaco4nIdlICoUPvRqvJqE73q/kIuBB3SgEDgoflyv8DIQV8qzExp1av9R11K0/AHlUooW4Z1EXph/b/xwjySK6xbvF9d+nPiUYYV2kQDjUZLqulfoPqUzybeOOmOvveNGk/3Zg4kA85iBe1SfLFTXK6SulCg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796719485; c=relaxed/relaxed;
	bh=2szj3RF+89WRclt/djRelUEHBkScBxeBXX67CtRs9C0=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=liGL+MLzZ/2ewEnnx4av/P8K0qd5d68YfwTenT2wqjGWy1pRdU3SJq3MFyP4WQW1euozrm19zWGGSBAeeboV/WjEHS3Mys1/G2mtS/7UIA/iY/vbNM8lntS4dkPUCVnoze+fnkxDMDI5I1RUdPSfo2PXnrHR9Wam9/uMYQNMvS2uDKRHkgfBbiVMqPuKgjZHR3nHI+HPcgMz+FKdORsS92Xl4Bzehk80NO9YoLeffMmsk4TdVx4aN5+gmHOWfUqcWYdfIsbOchDGqsQBU/MAFQG2961ttZ3lbJpobtj1KNlDDojI/QIuRJML8NQZ8WRYxcdJU/z3wtoZ/IpVE5BWbw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mJ74VGqv; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mJ74VGqv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkCFm0QpWz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 19:44:43 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUmDW3039982;
	Tue, 8 Dec 2026 08:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=2szj3RF+89WRclt/djRel
	UEHBkScBxeBXX67CtRs9C0=; b=mJ74VGqvhhkNG7THPjE9uL6jprRErQaD7BsPi
	mlMXYwqtX9UDbghg9u8SPNpj5qfjwj8dmrWW2hvkmV/ty6oZWfRz/dNOKDKPBpi5
	8pZC31XEV2xOM0GHd/syV+xct0xAvO+1RpqisfNE4XOx9BNczZQi5iBeBDsIsyQR
	MIpDUqN70eqx/V4/NYbDDnmafEcfnMMJeoNO3s1HE+b4iio+Ow299Jza48kXU3Iv
	3CEdEVDCfHCcyGG1mTV6ncmJVhQHs3fTRvRSlAwyWTWBbm07WCqFv9YI4efA3RQ2
	xu5NfyyxyJ0PL1xLb5ulh1CVw7XzhKCe5EW5QPzGlRQUKRVeg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3w73x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:44:21 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88f3xe3029639;
	Tue, 8 Dec 2026 08:44:20 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxscf4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:44:20 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B88iJP217105522
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 08:44:20 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B30C65805B;
	Tue,  8 Dec 2026 08:44:19 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8C4F258059;
	Tue,  8 Dec 2026 08:44:13 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with SMTP;
	Tue,  8 Dec 2026 08:44:13 +0000 (GMT)
Date: Tue, 8 Dec 2026 14:14:11 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Baoquan He <baoquan.he@linux.dev>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Nicholas Piggin <npiggin@gmail.com>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: Re: [PATCH 1/5] crash: Add crash_update_fdt() helper for
 architecture FDT updates
Message-ID: <axfDW_rgEYKleoUs@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
 <20261208062522.536576-8-srikar@linux.ibm.com>
 <axesSbdHevp1Qe6p@fedora>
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
In-Reply-To: <axesSbdHevp1Qe6p@fedora>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXwqEABiT1htA4
 fPma3pnVlyCreBaUr16YSBQgbudfnbjn0IbX4EBFUIVG88Th8ZN6TlEnszi1gQKvz0IV5lgOWKU
 dBQC3/39xxMmnDP1WZO3cZTbCGrYKV6AJv0vCFYFr8RGgBstWEEKi+Sfc35PjP0B3TWyoK4jFNu
 uiqsgwWGn9fy+UwDhFeaLqE/ogVvFn7R4Bp2fQ0+p1Bhd4KPF26tGivVWwXrkPIpVFEA48+pOrS
 HC4zSqDhjlbHu6b5wUjvt3sLSqyGalD0fDud77PC28t7/TDpbqGuFAHT4cFpdIT/b0XQ+f7MFza
 Ht8KRNKRI9B7v+nfp3h8vfQCGKeSX9yef+0/Q2I8ZBcleLm66ZwDKO61GcMZbfRHT4882cdXUYU
 d48+XvGhZTAXFgjtvtgXi4uYA41mTCxQjJgvWt+XZms/wcYCwiwhHbXYLN0kNVYJJQz/iCeVw8b
 CylGC3xgemStpyyt+1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX0B6oTw1hdOCH
 wUBzOTNhlPkz4ZnWPiurtngfm/d/9PtXns07beeei7v8sF5seCi/jruuV9/hS1hE/1Jo7mGsUfe
 DNGa9DGybfnu70KlqkwoxFu4dFZ3r7I=
X-Proofpoint-GUID: NpGUNCunHgYVq4tG3uepVNpCUokNYPkN
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17c366 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=iu9FNuHPveebsVpPGiEA:9
 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: vMDSsB0tVKBNo_SqH9Nay60yDZQzFXJ5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Baoquan He <baoquan.he@linux.dev> [2026-12-08 15:05:45]:

Hi Baoquan He,

> On 12/08/26 at 11:55am, Srikar Dronamraju wrote:
> > Some architectures (such as powerpc pseries) modify device-tree CPU nodes
> > during dynamic partition reconfiguration (DLPAR) rather than on generic
> > logical CPU online/offline transitions.
> > 
> > Introduce crash_update_fdt() and an overridable arch_crash_update_fdt()
> > hook so architecture code can update the loaded crash kernel's FDT
> > safely under crash_hotplug_lock() and kexec_trylock() without racing
> > with kexec_load, kexec_file_load, unload, or panic.
> 
> Isn't it that it's added in ppc side, later can be made generic once
> other arch has the same handling? I didn't go though the whole patchset
> carefully, just a brief checking.
> 

Thanks for taking a look at the patch.

Currently crash_hotplug_lock and kexec_trylock aren't exposed to arch
specific code. So either we have to expose the locks for archs to use or
if we keep locks internal to core kexec implementation, then we have to
fallback to provide an arch independent API that can the arch specific API.

I didnt want to expose the locks to the arch or other subsystems.
Even the current update_crash_fdt works similarly.
If you think that would be better or have other ideas, please do let me
know.

-- 
Thanks and Regards
Srikar Dronamraju

