Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486AE606A337
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 16:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gR/hEBVF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvdRY3n4Fz2ygn;
	Thu, 24 Dec 2026 03:55:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798044953;
	cv=none; b=gHLQzt02CuaVeKQN3/eAcf4Alph/++vvLug3O6pDADM+bBGJpludSoubl1j2jNAk0dyncMLj38U/+fn64EOIDwWT1LD0NqNBPVNIlwxnppbSh7IvyTSKW0Ws6KT7J9YKNJOsPkXsLmv80p6ddHe0kBwtyYY0PXtnTk97fOJ97MolQfhDcdbtgqbXep7FpFswwlZqfLT9261eLhx+pY9XFXQyo5N78C5LTHnfHncmkjD5SjxFAm39hcA4RXgws32x+Qz7Fqv/FmlCshfsG7BVHM/rQCCxJHLgNABl2RfA65IGYV2xmnmgry4Oo+GQG8jY9t6QCEWZex2x44p7l/TTsw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798044953; c=relaxed/relaxed;
	bh=SmBO/yxUIKe2AKzjCEd6lUCFaNaKKHcAu8/Xkbc6iOE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=OcOULr9eOVEuicUpbzFsvoGjguE7gi2mmLqCHExEasTNITL0TyMIc+6KyuwoCQprbZtUWo3xj31MeWuM6yFQ7neAMYZvYCmaJYtxgoK3sEQ0CpHOAR4IwInZ6gy54ZnqK/Wj90r3x9Xz9ATsbfxQEpYKTyRhTH4Jkl8fabblnXbp9yBLVc+jTe4QcSTnUnrF2i3Ac1X4/rMHB2Am+y3hScxwIVB7XSKxfSfj2Qr7uiZzZ+NeXuquyYkbNw5DAGcrzLtat5AHNZ92S/N3UphWS//k+4mvhTqnzPuMLJtSjZIefHcqUU1nr4T/2WCgkLd18YbdgrosigtecHs3VUAiBQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gR/hEBVF; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gR/hEBVF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvdRX4MTFz2yXm
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 03:55:52 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNG0I5l2704093;
	Wed, 23 Dec 2026 16:55:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=SmBO/yxUIKe2AKzjCEd6lUCFaNaKKH
	cAu8/Xkbc6iOE=; b=gR/hEBVFXb4fpMBMMCiws7eNfHRv63uTv6KElZC2JbdaNk
	8U7OChNvfUdhbI44NIFyp7Gg8W9lcCjdmMDuSwD4jqRmlufV7kruXE21uyjapAr+
	k7zwsMRJGNPxAiznQatm8b6KyqdbQl7fzDPbjECz8hK1FsCmhLsVnEMhx4iG6Tiw
	t7JAk9STGerACMOFvxOa9eIZOkA+5UZ65dn7klICpytEsBxmIQlUcRWdO3FyAg2H
	5dg8QIK3916I9/yxjpkZtk7xD1IV/G9Wj3BRTxMh+sJDeT2xKElctXJ3/dt8nyZ1
	ziFF/HFXnOae6qTl3nvTcbUgLjYTffXlEwSkFS9Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sg0228-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 16:55:35 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpLvH3615580;
	Wed, 23 Dec 2026 16:55:34 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh50av-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 16:55:34 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNGtX9224117976
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 16:55:33 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3A2D358062;
	Wed, 23 Dec 2026 16:55:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EBAB65805E;
	Wed, 23 Dec 2026 16:55:28 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown [9.39.21.203])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 23 Dec 2026 16:55:28 +0000 (GMT)
Date: Wed, 23 Dec 2026 22:25:23 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: Amit Machhiwal <amachhiw@linux.ibm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
        Harsh Prateek Bora <harshpb@linux.ibm.com>,
        Nicholas Piggin <npiggin@gmail.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Jordan Niethe <jniethe5@gmail.com>, kvm@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 0/2] KVM: PPC: Don't alias unclassified guest state IDs
 onto bit 0
Message-ID: <ayv8y9haFSTMXGix@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261202181630.21203-1-amachhiw@linux.ibm.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202181630.21203-1-amachhiw@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: IRrxSdlctnPSmK0GjbandRduJ6feS0UA
X-Proofpoint-GUID: RikBjn8VmCwy3gLG4B8KHlLn1j2HIk5O
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2bfd07 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=Hzk8VqldlgLeQvWg2ekA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MyBTYWx0ZWRfXy/7jSPCAqHOU
 TlHUCZGb6uw0RvE7f7o/bKPDmESKWqOJc5KKkIk41Wuu+SF/U2A4P/QZsa7dB3//rIs7xfR+zH4
 4ZSK56P6ssW5xSCQ/c7h3dhqMeHDncI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MyBTYWx0ZWRfX2vGb7v0tpL/z
 J2AsN1nfhAcSS70/KNTrpCQJMBk2Hw/PV4uEscx/g2qeI9eR6XpgxtFcjNTlhG+SH/2gidToVuk
 2UHfU+nWYrh1Lp3z5XsJ6KLiCoanDM8+rWs4fq+gQdSHCff2rJR530D+hqIlkGds5NAoe2Afy0y
 tdIDwbrm4BQKGc2bCfIQtjI2GynUX8LnFKPCD37KrG17+VpaJukrRKuYy9DW8hAg2y6LVOLL54x
 LuJ77TVOt6SvGJ19H6gGbapJza2Fl5IpmqwV8wboIEsQFSje7UzxyiMM8rHbJ0fYxXfUB8U7kmw
 7p0birU4O/ElPq2/1dJ3hV+p9G8DGX9wgdqMuPMUQkWuCTBToSYo2SxHWKeEY0suv5cfaHTUZD5
 pyQGRBfKWhfE2Yn+Nc4W/76vlPte/EXCvdFJCV4VdGvVgCJPc9MCqXzd2ZtySE4LDSULcgNms8U
 pnyKXCW6KAK5pfm52SA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230063
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:46:28PM +0530, Amit Machhiwal wrote:
> The Guest State Buffer helpers map a guest state ID to a bitmap position with
> kvmppc_gse_flatten_iden().  For an ID that does not belong to any guest state
> class, it returns 0, which is also the valid position of KVMPPC_GSID_BLANK.
> Such an ID therefore silently aliases bit 0, and because ID 0 is the terminator
> of the kvmppc_gsbm_for_each() and kvmppc_gsp_for_each() iterators, a stray bit 0
> makes them stop before visiting any other element.  Nothing reports an error.
> 
> I found this while debugging an L2 guest that failed to start under a nestedv2
> L1 with trap = 0xffffffea (-EINVAL) and an all-zero vCPU state.  The cause was
> a new guest state ID, defined by a change that is not in mainline, without a
> matching class.  Setting the corresponding register marked bit 0 dirty in the
> vCPU message bitmap, the message iterator then stopped at once, and nothing was
> flushed to L0.  These patches make the helpers fail visibly instead of aliasing
> bit 0 when an ID has no class, which is easy to hit when adding a new ID.
> 
>  - Patch 1 closes the only path by which an unclassified ID can arrive from L0:
>    kvmppc_gse_parse() accepts a zero-length element with such an ID, because
>    kvmppc_gsid_size() returns 0 for it.  It now rejects the element with
>    -EINVAL.
> 
>  - Patch 2 fixes the root cause.  kvmppc_gse_flatten_iden() returns -1 instead
>    of 0 for an unclassified ID, and its users handle that.  This protects
>    callers that pass IDs chosen by the kernel itself, such as when marking state
>    dirty, where a missing class used to silently corrupt the bitmap.  Those
>    cases now warn once and do nothing.  The warnings can only come from a kernel
>    bug, because patch 1 filters IDs from L0 before they reach these helpers.
>    That is also why patch 2 must be applied after patch 1.
> 
> IDs defined in mainline today all have a class, so existing behaviour is
> unchanged.  The series makes a missing class fail visibly instead of silently
> aliasing bit 0.
> 
> Testing: with a nestedv2 L1 running under QEMU TCG as L0, the L2 guest fails
> with trap = 0xffffffea without this series.  With it applied, the L2 guest boots
> and the new WARN_ON_ONCE() reports the ID that has no class.
> 
> On a Power10 LPAR (PowerVM as L0), with the series applied on top of a mainline
> kernel, L2 guests boot and reboot normally.  A kernel build run as a workload
> inside the KVM guest completed with no problems seen.
> 
> Amit Machhiwal (2):
>   KVM: PPC: Reject unknown guest state IDs in kvmppc_gse_parse()
>   KVM: PPC: Don't map unclassified guest state IDs onto bit 0
> 
>  arch/powerpc/kvm/guest-state-buffer.c | 51 ++++++++++++++++++++++-----
>  1 file changed, 43 insertions(+), 8 deletions(-)
> 
> 
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> -- 
> 2.54.0 (Apple Git-157)
> 

The entire series LGTM,

Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>

Thanks.

