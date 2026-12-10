Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B52606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CnI8I5hA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlNry4d1lz30Lw;
	Thu, 10 Dec 2026 18:00:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796886050;
	cv=none; b=kZiLYXYXiZGs7tpOw7JCUpOverV81shCSYHVZ0Q0jXD47qOypVzU8rquOoaVzVgvW9F1Re47M4DkigZANu3HvvRAd/HeBKMYR55tWJeNyr/PpovBNTP4OXhkL9P0/J2dOsjV44ZbMpQlhNxqiGY7u5lrCDuUHpMyYonEXxF/uHaOzl8lZnSK/JyKg3heAhkuBHaiPI1BCDKMPKWlRUfMEWAiHgZMjfudv70ROqy/L6WZhCRic+tlsZCr67X2UFJynJWHxvTgDUmoqo20cZSBnqwHJn5SNefG3NPHKtl+hwOAOPnNCF9Phl5zcKVSIK6dn3MaR/wIzJL9qclGqN1EHw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796886050; c=relaxed/relaxed;
	bh=nVVwE18SdXB4g8d8G6G7jJBxN9fhwH5UAsbGe//CoHM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=obKZku6wTQm8M+NBGxB5RHxPhuV0MOxdBk3+7LOfqTuSuJkVxkgYK2eTsuAvSUUKQp3WJ2jumtpUFtgi61dyp5U8IIdCuJyilYdZ+pvs35JrxhSSEgW5HqlS9pBTXhqBuoKa6LP5JvHja/b+4eqa4EwtxRYD8rhY2LBMn478T3z++c0c1bSdq7hO1gZncy6DjxZ/tlo2Dik14f+Mo3Q1Op2jRkQDZj4Teqw4FZxeNrr2Z5erUsJlI++DRQwbjpi7EzOlWyqFOZv/Wk+U8ghlzqf4qhitIrDf2+28RbyhQyS11QDtpj3narXT3uLixjoGKS34dex+4cxGBFn/EpT46Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CnI8I5hA; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CnI8I5hA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlNrx73Chz2yhY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:00:49 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA61nUM4140053;
	Thu, 10 Dec 2026 07:00:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=nVVwE1
	8SdXB4g8d8G6G7jJBxN9fhwH5UAsbGe//CoHM=; b=CnI8I5hAl9Nbf3p9/QZWke
	g1kAH6IOdr8t4cdDLnHEgZ4jgWDJfkiJ6odvu0ac/ypfTdK4MlimHqlR2QeXZfHJ
	8f0mWo3MlmGimpxFGNSM+VK7VdCglv4dV9Ry9hHsxVNL6knjeMKyBNhGF/h0FLJO
	0aCLLbb8wu+8WjkD76mIRFHXXYcTxT6mB1GmuE0kalqlGKUlPMXhegVGM1XkdnXW
	BNRfTHqNneW9kskWr/XlIoCPGvt/PTE1M6pM6EFHN3+Rf2KyJGFLDZXT5eV/dEnk
	clUPoKLglaQQAHTPjL+eT57VWWXnF9IFH2kWFncp9IPcdHOBEroYUC1y6VAkLo1w
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab47w0j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:41 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA1nVmY1052807;
	Thu, 10 Dec 2026 07:00:40 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6cr18-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:40 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA70cTZ8127058
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:00:39 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A848858076;
	Thu, 10 Dec 2026 07:00:38 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 121E95805A;
	Thu, 10 Dec 2026 07:00:34 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 07:00:33 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: sourabhjain@linux.ibm.com, Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: oohall@gmail.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 1/1] powerpc/eeh: Fix NULL pointer dereference during EEH event handling
Date: Thu, 10 Dec 2026 12:30:32 +0530
Message-ID: <179688591772.472712.12938968843865343278.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205053302.59009-2-nnmlinux@linux.ibm.com>
References: <20261205053302.59009-2-nnmlinux@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX/W9BNOhWXl6l
 g8zx20jdK/kj2C/RGL9v0MSQGAiIMpfANwl+QflS2tDdm2pNCsv/Xi/FQRXY6iA+SHBitwaEe8b
 aYdc0SDqbYbuxOkVkv0ekDP+d9gYOIDa+/d26TQZcesLJCSvfzTuSW3RvF28sBVGz+xae4c1Ec3
 GQp+xPj9xdjg0CKMDuX+CXznjurnkU1VTgsLTa874kfh5j4bwyA4J3cMAT7XlFmk9RuDhG3xi6G
 K6613QE0xcUDCA/F5BWpUraQIsCC3ejpgR+u7SG23s4Kzl2zL+35+2xmGEX95xGzNgXtrDDF9Na
 zyJS0V4ES/xWKobKUqLnHjdgwv7XVyKxAqrx/wunHir1iKKojJaMpzU9yHDHE9cEl+Zp6o9DdvN
 C3IXyFrnvzAilA37N5yVD037UpQeehH6myluICShZsvBf5+dcy7AKeXSegrLy+KFArhsujbMzWe
 cX0aFsbQWXY7/XPTaqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXwHipLa3PLPsz
 fqiK8cPP6WHbKZXjeGWvLhdl4d00HwbS1TAILhDCZStT9H3pVvHg06d734Xu9WBYHzjxCrkNU45
 Vdl32iO73hTQ5esXfPoOr0g+gGGWZXg=
X-Proofpoint-GUID: E99ei4Fknm5K_jD33lkK41ET30pXM6Ys
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1a4e19 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=Cv4BwC-C2RJGHAN_wFAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 8FMk5CrOuM5dOx-5sVyXKK8399iRplUp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 11:03:03 +0530, Narayana Murty N wrote:
> During EEH event handling, eeh_pe_report_edev() may be invoked
> with a NULL result pointer when the caller does not expect a
> PCI error recovery result.
> 
> If the associated PCI device is no longer available, the error
> path unconditionally dereferences the result pointer to set
> PCI_ERS_RESULT_DISCONNECT. This results in a NULL pointer
> dereference, causing the kernel to crash during EEH recovery.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/eeh: Fix NULL pointer dereference during EEH event handling
      https://git.kernel.org/powerpc/c/67efed53575db6aab5762e6340f6c9d10b77c144

cheers

