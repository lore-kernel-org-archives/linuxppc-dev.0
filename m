Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E091606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ORf4vtdX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0kl5Sl0z2yjg;
	Tue, 15 Dec 2026 00:04:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253471;
	cv=none; b=BPQgX402cnlJ3iJ9A4zbmkhKoHjAEoh8fy0x+vEcVacECQCvuxHIMaV4tkKPNHm97j8e8BxiDLyK7dLpjTylGPUDrVR7CPV+jRC1zWNTm2KA/K0BwPY6tBPlTnvcYDW25mV1fPo+92LGBo20ZToGGCd+fvaYw+m/dOZS9qqMJfwbNp/uGfQ0cL7kRQ/qKY5tIbo5z/ghYpP/YCEv9F4OqD1j+9gjopWJqM27ATEPqBXJCKnY/vfN/KxByxksWzQpG0XeLRC/YgjCuoQKi1QNA13EtUGtfkm4r5KZVz8L2ES/5vXvrfhRBOuP3VKSpzxNl59A/3tMfhoNzXCa8awN8g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253471; c=relaxed/relaxed;
	bh=pTbU6FT+JQPT3B7CnXw+G+tcNKLvnP3ld9fC6+TuPAI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=ZdxDaBTTQxId5HRlmxmmlIRGnCSCxcAeqmSwu1g0MpePliSWBlrf4Z1liDSMz8KHEjlqW41/gjatcFY7jhUUmwJpapxcy1YP+cO2mExBuqy6+l8djVFU2i++1VpGFU0/R4msg2dRBddzt5r3nzfY8bL46rYOHTfDUFdAKyl5lUYlvDmKhy7/xuKyuLzX+fXy0WnxZp4ALa4y1fCIIgNv6VimCCLlnzgG9iafUdynP+1fBDzCoLTtleWzukMKQio1hxySCZF+U9nC4L9H5k5orxiMZnaVwSxy/YMWedTVGej4sUhzHBW0ppdE2WAtuR7nLtVNlcoYebj0ebOLTqfu8Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ORf4vtdX; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ORf4vtdX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0kl0Xp7z2xpt
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:04:30 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUA5K1612942;
	Mon, 14 Dec 2026 13:04:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=pTbU6F
	T+JQPT3B7CnXw+G+tcNKLvnP3ld9fC6+TuPAI=; b=ORf4vtdX7rdn5J37CRj1Xm
	uRwqQvwGddOkC91/SglTDRenC28F+2VzSt1im7MDS1Ab4I2BdptWUeZCYr+ONwCY
	kZfl6GmO+/LE5rvvriQ4dYjsNJTyaxrva3xESCdRcZ45y/mntGybbixmDzF2nBd/
	W5MVkQnMwpOcxeeLC+Gif8dY/bBoEVLPjVfOu+e/foxSW6MIeG+nzJNN0j7UmVeZ
	FvFgFUkQ+lXp6DjVTclsl/u+CSPr+huVXA1mAzhAAjhGmUkQVa0nr8zeWmM4RkA0
	2Clnk1egqZhoDgQHFUEBhpnuFxwmZbwwGFHziB0ctkqVFcNScIcULBtX3midADBg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpdrcc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:21 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJbjJ3881764;
	Mon, 14 Dec 2026 13:04:21 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgcscx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:21 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED4Kg831588964
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:04:20 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 69C0458065;
	Mon, 14 Dec 2026 13:04:20 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E85BF58055;
	Mon, 14 Dec 2026 13:04:16 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:04:16 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Jeff Mahoney <jeffm@suse.com>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] macintosh/macio: Fix sysfs output in compatible_show()
Date: Mon, 14 Dec 2026 18:34:14 +0530
Message-ID: <179725330888.40760.2933828355567827351.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126132930.394539-2-blum@kernel.org>
References: <20261126132930.394539-2-blum@kernel.org>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: D_amrq3Mm3pmgsqszbYrKKor5523cFes
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1fe956 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=vPBLzGKOrW0-RCobHCMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX6MYiYaEa4nFS
 CkJov+Mf9H9nCBbscA0rA1SFyDnl8ccCASIQCJujztSuFvki4MoDeNf1vYdx/dxAZYc1/JaI6vh
 eq0GluWCXmhMeOYVjv3SA2GcTDDPT5I=
X-Proofpoint-ORIG-GUID: YdaJDDRAmuqoeVq4jcoU4KayIcrQ2245
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXzCw43vktdCM9
 HvSyJFdJhRBEkPiZhciBnxrAMvG3qMJXdywmtMcjcA87+lTskYLpP81EiKMp+rmqIqNjkzDE2E1
 9obj/P5ATeM/61/aq9r1Ubnlbgkvh/SKwDvCGZzXI432V34dmJBCcRsNM9ET13diCmE0UHVotb/
 yuWvz/T85xKMksCfBqwUSdPa+ji5pcSxe6t0Nx3C0RA2rDPPvkH/n+TJp+gpt4MN6RNaY5S8N8I
 Jk6zBuDQFt/F8SKS+MTL9RPz06o0HP+x7cpxcSJbJ3SzLvsOpvGsezxV6OaWarj0xCwUbuYBCxt
 s0i2oHlmagWs9rpN3ZrQhc776lj4qtlgKdk86vfz3l65fNEYf+G9CfmiLKePxeh/tw89w/lWvUr
 /Wdg83tEEtWlJAt5PSCCFjqDvX3xw9P2O8/YoAomaTqdNFf7EI/fT3YJ9MhBOG89enyvhIqo+Uf
 C+SodAO8iEWiv98kwLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 14:29:28 +0100, Thorsten Blum wrote:
> compatible_show() incorrectly advances the buffer pointer by the
> accumulated output length instead of the length of the last string.
> If the property contains three or more strings, this leaves gaps in the
> output and can truncate or omit later strings.
> 
> For example, a PowerMac11,2 OF dump [1] shows the compatible strings
> "mac-io-i2c-control", "k2-i2c", and "keywest-i2c". The first two strings
> take 19 and 7 bytes, but buf is advanced by 19 and then by 26, so the
> third string is written at offset 45. However, only 38 bytes are
> returned, so "keywest-i2c" is omitted from the sysfs output.
> 
> [...]

Applied to powerpc/next.

[1/1] macintosh/macio: Fix sysfs output in compatible_show()
      https://git.kernel.org/powerpc/c/23b936e21db9e9aa2fee0cf3d75853e4b4973d03

cheers

