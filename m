Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E16E606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 14:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UdzBYWtS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkLbX5hmZz2ySN;
	Wed, 09 Dec 2026 01:15:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796739336;
	cv=none; b=jVl2bwjhxADrAMsHljl7428NkE3m+r/GT10pynthIhWfMogUTQsXU/eGMvivi7XMbKZkJHwngEX0E2zsHJNziyaXi6q52JsT7FSGLK4a3Uk9RWY/sbKXpsUH/Bt4lXgGrnpaEk5tiXfnU+i4RawJAnwgiZ9SLbdgeFX5xKmCxr5cfCmSjPAo8ztK7C+F4yjCLr7IpZriJOBecfkL44WxyN+fgKBF9O/Z9HbHyZUNHPqZ9H0TyTgzngJ0XUFYWIubvcmFZITdNVXa/zyo69quZxu3lE54vZbq7anrIllskLPUK+xiSJIWMrfKBn6lAHiKOeQwQyXLKVQa7DawqehJeA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796739336; c=relaxed/relaxed;
	bh=+QTcIfnOQT3l9FUIMkA8hFREWctQwafkS6oZ0Z4zkZY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=gYib6H6U6RWQPxEKzcCE1daDAnC/uhxjHnCjiZDraaKVzGgl/QvIU5pteWscSHbvfbvWfEBHWiGixyiUfBA1AlVNVD3FENspkIVE3r38QEyPM6b6PpvlhIzKafC3hwjbg0MIoW/h14ZmPnI58DFzv0LnreBA2twzVfiO66Nlm2YKisi6/NPBAnmcSFuBDs6byPdiX+kp2IVWuSau+3VnH5JtVItzvwyUOP9Z5IBhAmfeKvtLuLbd2H8AKuhfSjtjisRq4OnG0Xv/OZSo+YfhZlmHJlJ5zJn1vakk2n0p0H8L3dAgjXqc3Z0BNsD7GuNf9F9KtHpQDUXFGABsjX8qng==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UdzBYWtS; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=amachhiw@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UdzBYWtS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=amachhiw@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkLbW5QpBz2ySH
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 01:15:35 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUDqU996633;
	Tue, 8 Dec 2026 14:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=+QTcIfnOQT3l9FUIMkA8hFREWctQwa
	fkS6oZ0Z4zkZY=; b=UdzBYWtSjqNKxmZxjyo6YAiXt4kKCLrX5mY1tQV2zBbgpG
	WsAXNROIvE7+hz1sfNZfU83wKx/LVz/IaWQxHzs71U8cVbLlEMrbRk3pMsafKYRC
	XWskjp0iFPHjTr16wLz0W+BBWdzu6+kmjJ/fobaDk4qgWQZ6qCU5tacoNH6I5t7S
	5bhCtA2QwUG8dBePIXgnwgx+J0CN6BQoMVM0anhmrktV2RDhyTIGyqL5adW2m5eb
	hDtqvN0L8Ji1VisyXrPLnuV02b8c0O3Y7ZLv89vOToVMo6Qp69rrTCrurd77XuT2
	7vua0Pn+O7GVeFut2sx7IlovEZ88qTFxxZcLgzjg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca436hgy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:15:24 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYGMW1365678;
	Tue, 8 Dec 2026 14:15:23 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee2813qt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:15:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8EFMO116515830
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 14:15:22 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2F78B5805A;
	Tue,  8 Dec 2026 14:15:22 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 888045805E;
	Tue,  8 Dec 2026 14:15:21 +0000 (GMT)
Received: from fedora (unknown [9.5.7.39])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 14:15:21 +0000 (GMT)
Date: Tue, 8 Dec 2026 19:53:54 +0530
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
        Gautam Menghani <gautam@linux.ibm.com>,
        Harsh Prateek Bora <harshpb@linux.ibm.com>,
        Nicholas Piggin <npiggin@gmail.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Jordan Niethe <jniethe5@gmail.com>, kvm@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: Don't map unclassified guest state IDs
 onto bit 0
Message-ID: <20261208195152.5a6baff2-d0-amachhiw@linux.ibm.com>
Mail-Followup-To: Madhavan Srinivasan <maddy@linux.ibm.com>, 
	linuxppc-dev@lists.ozlabs.org, Gautam Menghani <gautam@linux.ibm.com>, 
	Harsh Prateek Bora <harshpb@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Jordan Niethe <jniethe5@gmail.com>, kvm@vger.kernel.org, stable@vger.kernel.org
References: <20261202181630.21203-1-amachhiw@linux.ibm.com>
 <20261202181630.21203-3-amachhiw@linux.ibm.com>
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
In-Reply-To: <20261202181630.21203-3-amachhiw@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0OCBTYWx0ZWRfXxzoTShnrBsr/
 gSoidigq400MqnaivqrDCxGlz73O0BC5aj0rWQ1Uj6o/p0W/+1njvvsmgbxISXK5ft2T3ldJKWB
 foRJkeHwSp2WcdYrgrmc12WZ3XKO0+LReWCkXn99r5G4jm+Uy2qcqTxbqWHwbYq5n0PSwQzutte
 ntV+reHHvHwTaql1CkaU9acPLVZfUVb2SxQJKNzDB+rqvDfeea9AjHCZxAOKyagR9mSlpGsqS+9
 CiuNtHs/eoPoSNFYDmJsK0GpDIFBqg2JqvoKI/kQieJVcXeZQvsxL3fpMK/zb3+rjFN8O4I5Deg
 SEWtlPHCo9idEm9z+TNHKFYJ36lt5TiwqFS5L6DGnij+Kyf8hmkUucTmXX8uDvOUHJxycKzLJmf
 ybBY10cDAnZNOvCdFiwuBsQnEagUEorLf3QGzYnqaBCQcMvlxcZaRFQxAVDJ8bzOMGVpkI/rAiL
 BOIIJlM7oAJ6kuXgmVg==
X-Proofpoint-GUID: BujogzJe62lAMyS4T7AJiAsRTNhGAhUm
X-Proofpoint-ORIG-GUID: YKFnoqZJFgVfMIyyo3vzzU3igU8SnVT4
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1810fd cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=1NmHXMIh8LyZhutXKJkA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0OCBTYWx0ZWRfXx60NwdL8xCiP
 sqA0pQMciyAQyV+vaLKC6Vhy7Ba0vx7NPVoSYMw6ntabuqKU3v2Lo27H56IbEfKegDNmRJ3utlU
 h1W0tiA4hkvGmTqg+fP6jNANbHBoV7E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080048
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/02 11:46 PM, Amit Machhiwal wrote:
> kvmppc_gse_flatten_iden() converts a guest state ID into a bitmap
> position.  For an ID that does not belong to any guest state class it
> returns 0, which is also the valid position of KVMPPC_GSID_BLANK.  A
> caller passing such an ID therefore silently reads or modifies the
> state of an unrelated element, and because ID 0 terminates the
> kvmppc_gsbm_for_each() style iterators, a stray bit 0 also hides every
> other element from them.
> 
> Return -1 for an unclassified ID instead and make the users of
> kvmppc_gse_flatten_iden() cope with it:
> 
>  - kvmppc_gsp_insert(), kvmppc_gsbm_set() and kvmppc_gsbm_clear() warn
>    once and do nothing.
>  - kvmppc_gsbm_test() warns once and returns false.
>  - kvmppc_gsbm_next() warns once and ends the iteration if the previous
>    ID is unclassified.  The old "flatten(prev) + 1" form would have
>    turned -1 back into position 0, so check the result first.
>  - kvmppc_gsp_lookup() returns NULL, as for an element that is absent.
> 
> The guest state buffer is produced by the L0 hypervisor.  PowerVM is not
> expected to send an element that L1 cannot interpret, but other L0
> implementations exist, for example the QEMU TCG nestedv2 model, and L1
> should not depend on that.  Elements received from L0 are already
> rejected by kvmppc_gse_parse() if their ID is unclassified, so they
> never reach these helpers.  The warnings can therefore only be triggered
> by a kernel bug, such as adding a new guest state ID without a class,
> and not by the contents of a guest state buffer.
> 
> Cc: stable@vger.kernel.org

As Sashiko pointed out, this patch needs a Fixes: tag which got missed while
sending the patch.

Fixes: 6ccbbc33f06a ("KVM: PPC: Add helper library for Guest State Buffers")

> Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
> ---
>  arch/powerpc/kvm/guest-state-buffer.c | 40 +++++++++++++++++++++++----
>  1 file changed, 34 insertions(+), 6 deletions(-)
> 
> diff --git a/arch/powerpc/kvm/guest-state-buffer.c b/arch/powerpc/kvm/guest-state-buffer.c
> index 21466bc4741e..40966a8b5989 100644
> --- a/arch/powerpc/kvm/guest-state-buffer.c
> +++ b/arch/powerpc/kvm/guest-state-buffer.c
> @@ -325,12 +325,19 @@ int kvmppc_gse_parse(struct kvmppc_gs_parser *gsp, struct kvmppc_gs_buff *gsb)
>  }
>  EXPORT_SYMBOL_GPL(kvmppc_gse_parse);
>  
> +/*
> + * Returns the bitmap position of @iden, or -1 if @iden does not belong to any
> + * guest state class. Bit 0 is a valid position (KVMPPC_GSID_BLANK) so an
> + * unclassified ID must not be mapped onto it.
> + */
>  static inline int kvmppc_gse_flatten_iden(u16 iden)
>  {
>  	int bit = 0;
>  	int class;
>  
>  	class = kvmppc_gsid_class(iden);
> +	if (class < 0)
> +		return -1;
>  
>  	if (class == KVMPPC_GS_CLASS_GUESTWIDE) {
>  		bit += iden - KVMPPC_GSE_GUESTWIDE_START;
> @@ -379,7 +386,7 @@ static inline int kvmppc_gse_flatten_iden(u16 iden)
>  		return bit;
>  	}
>  
> -	return 0;
> +	return -1;
>  }
>  
>  static inline u16 kvmppc_gse_unflatten_iden(int bit)
> @@ -442,6 +449,8 @@ void kvmppc_gsp_insert(struct kvmppc_gs_parser *gsp, u16 iden,
>  	int i;
>  
>  	i = kvmppc_gse_flatten_iden(iden);
> +	if (WARN_ON_ONCE(i < 0))
> +		return;
>  	kvmppc_gsbm_set(&gsp->iterator, iden);
>  	gsp->gses[i] = gse;
>  }
> @@ -459,6 +468,8 @@ struct kvmppc_gs_elem *kvmppc_gsp_lookup(struct kvmppc_gs_parser *gsp, u16 iden)
>  	int i;
>  
>  	i = kvmppc_gse_flatten_iden(iden);
> +	if (i < 0)
> +		return NULL;
>  	return gsp->gses[i];
>  }
>  EXPORT_SYMBOL_GPL(kvmppc_gsp_lookup);
> @@ -470,7 +481,11 @@ EXPORT_SYMBOL_GPL(kvmppc_gsp_lookup);
>   */
>  void kvmppc_gsbm_set(struct kvmppc_gs_bitmap *gsbm, u16 iden)
>  {
> -	set_bit(kvmppc_gse_flatten_iden(iden), gsbm->bitmap);
> +	int bit = kvmppc_gse_flatten_iden(iden);
> +
> +	if (WARN_ON_ONCE(bit < 0))
> +		return;
> +	set_bit(bit, gsbm->bitmap);
>  }
>  EXPORT_SYMBOL_GPL(kvmppc_gsbm_set);
>  
> @@ -481,7 +496,11 @@ EXPORT_SYMBOL_GPL(kvmppc_gsbm_set);
>   */
>  void kvmppc_gsbm_clear(struct kvmppc_gs_bitmap *gsbm, u16 iden)
>  {
> -	clear_bit(kvmppc_gse_flatten_iden(iden), gsbm->bitmap);
> +	int bit = kvmppc_gse_flatten_iden(iden);
> +
> +	if (WARN_ON_ONCE(bit < 0))
> +		return;
> +	clear_bit(bit, gsbm->bitmap);
>  }
>  EXPORT_SYMBOL_GPL(kvmppc_gsbm_clear);
>  
> @@ -492,7 +511,11 @@ EXPORT_SYMBOL_GPL(kvmppc_gsbm_clear);
>   */
>  bool kvmppc_gsbm_test(struct kvmppc_gs_bitmap *gsbm, u16 iden)
>  {
> -	return test_bit(kvmppc_gse_flatten_iden(iden), gsbm->bitmap);
> +	int bit = kvmppc_gse_flatten_iden(iden);
> +
> +	if (WARN_ON_ONCE(bit < 0))
> +		return false;
> +	return test_bit(bit, gsbm->bitmap);
>  }
>  EXPORT_SYMBOL_GPL(kvmppc_gsbm_test);
>  
> @@ -503,9 +526,14 @@ EXPORT_SYMBOL_GPL(kvmppc_gsbm_test);
>   */
>  u16 kvmppc_gsbm_next(struct kvmppc_gs_bitmap *gsbm, u16 prev)
>  {
> -	int bit, pbit;
> +	int bit, pbit = 0;
>  
> -	pbit = prev ? kvmppc_gse_flatten_iden(prev) + 1 : 0;
> +	if (prev) {
> +		pbit = kvmppc_gse_flatten_iden(prev);
> +		if (WARN_ON_ONCE(pbit < 0))
> +			return 0;
> +		pbit++;
> +	}
>  	bit = find_next_bit(gsbm->bitmap, KVMPPC_GSE_IDEN_COUNT, pbit);
>  
>  	if (bit < KVMPPC_GSE_IDEN_COUNT)
> -- 
> 2.54.0 (Apple Git-157)
> 

