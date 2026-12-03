Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABC2606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 07:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iLEccxae
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg5VR6jKZz2xL4;
	Thu, 03 Dec 2026 18:14:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796282095;
	cv=none; b=oIlfVmvP0ScWx+3M//QkNlqID6ABcUCc8E0mByiQ0/WbnDM3izz6650nNwStfO9RwfLzY6gccPk3aADZGWc4uSaR6ADEjMCkO+sVT3lV0OM9fAMs6Ubq4d2usC96rkXempEuh6zV8KRynZ3WW8ZAPe0jZMqeiQXorH1NSQEFntDETkoAbFaeYQbuKbzmmf/AIduArLPHRmHouF6Vp/bnlAEerolb3+ZDsVe5HWG7HU1VW9DzfBzWEbMKf3bp5ZvfdUdr/RTL83j039l1NTOH24/yDcUvp2cvm1DQNzdi0tyejekYrqYm5ugAkNioWDvvTvhZUu2VmW6tDS9hS6s6vw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796282095; c=relaxed/relaxed;
	bh=ICNHEYrXno1eqCPbnYcl4KtoX2Gs0n46JH481oDqfvk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=owS71dtgGaWvljcnzEe4KAycOHmjS65URn9jrUIpd3eexsvHSuCAZy/6x/Bgywl6nolxIY/mOpB7YfIVAJRlbFrQZ/K/3YI5Wmth0Vp4X64MvqDSXFc5wgIBWa95u6A7gbUIW4cycAXxkqaR3d9KYS+Acu3oAWg0O3yjp5NhPRFbwAjgOnANjHxv8JFt4RVuhV2AnZjEAwAxSG8bq8J+jyEaLtX16uX86z+uB+/nR9eqr/rw+giGkRBN06ZiUOzhPa0Rf49s1PtRi2lAUIJWll8GXD1i5s3KoZv/VwW84avz6zAD4LVGJCvBa1XJgz+ZUq/JmVAD7Q+3pDwEVxQFOw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iLEccxae; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iLEccxae;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg5VR0Kctz2xKQ
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 18:14:54 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374pt52699877;
	Thu, 3 Dec 2026 07:14:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=ICNHEYrXno1eqCPbnYcl4KtoX2Gs0n
	46JH481oDqfvk=; b=iLEccxae6qBEcIDk+KVBJ+hIMgJUy1yVpkKCnGp3Zzb4lu
	4SSK3C5TPs/+RqPsJQ0QMLf8HksyUL/1OFySJyxCRN3jT2FlMAFtOUWxU8pCMWf0
	K+ab0a15GyCzKDNbUGhnQcjwK7e4BuXQ5QcagDQupvLnjtboAnFb6udJQASMfBEt
	v3ZMpLsipLg25uHqvRshc0mEXpsLpkKL0n/sUQEE2a8wGLIk1LvzV2ZSgZPFE+73
	O+PhTHfB+jko3KnagJjfNbsiF5T5T3n1Qt9LW6L+AhImjyiR/tfobnUrKmnyKnPB
	MCRB0RQ6YPB/9EyIS9r58iWU2UTp3amLFBNVaoJw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7uup5w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 07:14:41 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36nL5D055327;
	Thu, 3 Dec 2026 07:14:41 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnre9f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 07:14:41 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B37EePR8716906
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 07:14:40 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 54D0858068;
	Thu,  3 Dec 2026 07:14:40 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 808585803F;
	Thu,  3 Dec 2026 07:14:36 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown [9.123.6.5])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 07:14:36 +0000 (GMT)
Date: Thu, 3 Dec 2026 12:44:30 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, atrajeev@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/trace: Print hcall names instead of opcode
Message-ID: <axEWa4pHBS6NvVzQ@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261201114918.480380-1-gautam@linux.ibm.com>
 <f416b460-df8f-4b83-8caa-b80e9ded5e03@linux.ibm.com>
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
In-Reply-To: <f416b460-df8f-4b83-8caa-b80e9ded5e03@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b1116e2 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=xYx919XtWxNKsK2Orz4A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: QkYR_kmVvDtZommY3hzUe5V6HlES1f2K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX2pj1KBUBNNpL
 6cIyIlUknHAwZlI8sNeSps2pRrz75Ip+qr+Yk10/7l8lm4/HSnHbw0O6bynMXh67U0Y/Oc7xtwF
 N2F98YaQNhghKF1MjOiZJDYMaulPzOQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX+Y8Os4pockY/
 ySRXvlQZSdqtuYn6EvlQPzkkwjwt/9iApFXMRLSDQLijrKWF7pqOe5xkSGwzMaVzhRNLyj0ZLrD
 EzDCqH0lzT6sAbbNbdi4yZwjgREpHhe5sZw515GyhYC4Progf7/98fBx8TttxEnN2v3B1xZGRvJ
 d5x/+x+u4wo9EmiPETibiSzwR9Qogi8goukTI9sOoc9jxzLp4wVoRcqhx8XzSdmju3ICmhOXZyD
 3ZqzzHTWSvgMn4v4jRPcFZYrM5oQulSFKXJm386hmG0A5ediZSolnOR4/HkRyK+HjpvPjAbgW6b
 ekTip8tQf66WI0t9762vpjewZEKmumWLw7/JHd9+iGq+c6FfvRrTuhDXsc/2A2kAT28k2dgoE4v
 o+4TrZwuCH4Iu8W456/LlMpO/TQ2SgFe281+3iuoofT25PkViODlOb63y4hiDmxS41K2QUSbM3F
 WV8yOcd2mOc46Vf8TPg==
X-Proofpoint-ORIG-GUID: u01Wyt-IIUjGQHh4MylgB4xUcLKyFxss
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:21:14PM +0530, Shrikanth Hegde wrote:
> Hi Gautam,
> 
> On 12/1/26 5:19 PM, Gautam Menghani wrote:
> > The tracepoints for hcall entry/exit currently dump the numeric opcode,
> > which is hard to decipher.
> > 
> >   # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
> >   # perf script | head -n 2
> >   qemu 909223 [009] 410908.006287: powerpc:hcall_entry: opcode=1136
> >   qemu 909223 [009] 410908.006345: powerpc:hcall_entry: opcode=1148
> > 
> > Introduce a single mapping that can be used by powerpc:hcall_{entry/exit}
> > and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.
> > 
> >   # perf script | head -n 2
> >   swapper 0 [054] 921.499724: powerpc:hcall_entry: opcode=H_RTAS
> >   swapper 0 [054] 921.499742: powerpc:hcall_exit: opcode=H_RTAS retval=0
> > 
> > Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
> > ---
> >   .../powerpc/include/asm/hcall_trace_symbols.h | 205 ++++++++++++++++++
> >   arch/powerpc/include/asm/trace.h              |   9 +-
> >   arch/powerpc/kvm/trace_hv.h                   | 139 +-----------
> >   3 files changed, 214 insertions(+), 139 deletions(-)
> >   create mode 100644 arch/powerpc/include/asm/hcall_trace_symbols.h
> > 
> > diff --git a/arch/powerpc/include/asm/hcall_trace_symbols.h b/arch/powerpc/include/asm/hcall_trace_symbols.h
> 
> Since there is no short names here, is below better and less error prone?
> 
> #define HCALL_SYMBOL(name)	{ name, #name }
> 
> #define HCALL_TRACE_SYMBOLS					\
> 	HCALL_SYMBOL(H_REMOVE),					\
> 	HCALL_SYMBOL(H_ENTER),					\
> ...

Yes right, will send a v2.

Thanks.

