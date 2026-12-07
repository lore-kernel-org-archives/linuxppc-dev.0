Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D870606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AyZZM6Vd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjmkq0jdMz2yNj;
	Tue, 08 Dec 2026 02:49:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796658595;
	cv=none; b=B658qNlmry0a2S4caFUsFWPo/2u2vcHRguB599BOjF2w6S8cWZwXVkSgPvMAuE1Vq/oafbtLufpWEs4pOuFBPNtK3qRZ79nPuXMDbGBLn1of3rAqwSUCMWH4GNuZdOTRlhM9hVahqKM1MPcjldsQ7G1k6bBT24UlTymXmmUGg5W6Hey7moGYzDdqpNAj688lIdAGiP0bWc39I9Wl3KOVWf3LeNXMVsZ0fZRBi/1M9rdVxGJsyoFKfMMVMdlXnkLobIhUz4PPzwD79vRUIyxdVVD8Cz+j4nu+0LqA8c7msQanIcXWab9f+cV29yMQvT21AF7zZvt7YYoWLrsshFXf9w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796658595; c=relaxed/relaxed;
	bh=ZwphXG+lMY0nXpyLt84+IPz/lrIJhRBk5W7Me409zUY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=BS3qldBARWUOl8wlzRj+oUmzlrcJ0bUgE3gpirs7u2lEBftHxgYscap2FdSLtOxAcQVHldAyN/e77ruR/+Qx5l6xAZ0TlBIW/+7tc3X0oQzfzEWE4EHs6XDD9j03jJE+fOlQrZLnFuHMJ6rp/Y8vf3efGASnfqYbcI+WFbJefO7Tr5U+OWz5n/zfJO2s7LMChDSDCKd1IvxMWOAJorUrs5dodRm72JOUpdJDcYz29UJNdMBhgYXOX5BkCPeZFsAhlNQoN2FLhm09c4D+WQ7lfOznJK8BD/BAZE06w3paYEYmft+LVt1dU31+h42BFaEBF6T/vV6y349cLc3Gr4YIZw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AyZZM6Vd; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=hca@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AyZZM6Vd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=hca@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjmkp1WxCz2y2T
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 02:49:53 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUcRw2536822;
	Mon, 7 Dec 2026 15:49:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=ZwphXG+lMY0nXpyLt84+IPz/lrIJhR
	Bk5W7Me409zUY=; b=AyZZM6VdTxWvI1Q1zdZaXjnntisAusb0XdrLPO++mV35xY
	WKZSLow167f89LP5F3IBmSeVokLRn/UBS3/3wz3wcUuFxj8zi6tpMipvdb9+ieZb
	QRgLBET2M3euQ4EC5qb+KcMSAyHSCMsWzsE7F/g6nG7NG6evwVtCfE/Q/z/0PUKW
	BG7aWWlaFVGA5np8mZt3Gda1NO9esxfcGceTwLOn5MQVrhD7ekAW1eht/PueQwGQ
	u5ucjRNMbvXhbBYzIKH8e7stlREhUVTbNkuhXF1rvdsGy0rg7LIBFNNr7VSU5CtW
	LeptqAnBlcmGLnbGgWzjgJsbH1NuGalmh8FxxArQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s1frp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:49:18 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FYKtF1982968;
	Mon, 7 Dec 2026 15:49:18 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavnxyu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:49:18 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7FnHMb31130160
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:49:17 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F420B58052;
	Mon,  7 Dec 2026 15:49:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6685E5805A;
	Mon,  7 Dec 2026 15:49:11 +0000 (GMT)
Received: from osiris (unknown [9.87.150.138])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 15:49:11 +0000 (GMT)
Date: Mon, 7 Dec 2026 16:49:05 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linux-mm@kvack.org,
        Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Borislav Petkov <bp@alien8.de>,
        Brendan Jackman <brendan.jackman@linux.dev>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        David Hildenbrand <david@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
        Paul Walmsley <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
        Russell King <linux@armlinux.org.uk>,
        Suren Baghdasaryan <surenb@google.com>,
        Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
        Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
        linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261207154905.27838Ecc-hca@linux.ibm.com>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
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
In-Reply-To: <axasUJOknSdOWZfc@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16d57f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=WvPB427MvLEKnGw25_YA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: UQ4jd3J9oLDq-_mt10TX8-MNWeBrR_J5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXwOgN7H52hPjB
 Vi87ruG3FHMP//xd7+F+0F156TbIhLKV1yXlF4yGhWJmj05tAz2qFJuOgZttMi8drEqLOoWux2u
 YuooQsjMrWq3fbi+X9BslrpdVTIU7AJWGQTRVYbFt+F+r6dnLOdh3sduzj+8ouTBrarQWTl9VlM
 wWs8Zv/ahdzUFGGJ5w5adBmvd8+cI99j6efHtF6/0mRzCBPGWxhB2c3cOvU7/agwsmI8jeHxIrG
 +9ksxjHuiZRzKax4r9vXqv6T4XxIPYRe+SwBUZDm0X5XOjFzjI7zF01Ff8OLbSL3GDp3Z2/MyDO
 9b+Jr+z5KsS04GpTZMz6YTPHMHCZnr4rTtfCr7EcFWRkGggIsaMwheRBr6joM4tTVB3RHINoeKM
 AlOU4jcfDF784VaHvJsMhVoGfqtPN+yxu9go658C4qVkgsOqGYPf3FUZxFAJlA+8E8lSHXFaaB5
 UspnbF1SwS/TSV0+c7g==
X-Proofpoint-ORIG-GUID: HHwq3ROejxvb8_O10jb1_7-hHstY7LlS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX5Pxls9VQxhlv
 I4+cjAJ8Krmq6sPTFhjX+hG2JPS+cGhpzx8OGCw5mct1bT+9777iRyEoQVgbopQoSc2NGBwD/d7
 sGcPUEkyy56Kecp9iqI1xeo6ZJyesoQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:
> On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> > RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> 
> True, but the essence is the same :)
> And I like RISCV name better.

s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
would have been named set_memory_ro_x().

But maybe it is only me who sees some inconsisteny here :)

