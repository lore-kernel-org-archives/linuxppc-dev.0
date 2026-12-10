Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038FB606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WHAEYgRu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlNsR5CZ4z2yXj;
	Thu, 10 Dec 2026 18:01:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796886075;
	cv=none; b=Q9opq+mVabyTbYaurvLaJF/IFs0pdybnA5EiWe+WaaLEkpR42V6pXV9thqaQohXSl6kJGg83Hu7DftKJjb3Osp9qU0dYRMuhpcBlc9IqCvySi2SpI6eirAToZxvSfDJjAvzuUR2t724Wnb673Kvz7Jvqw8FSQRh0CBnmfqdNq1wBkV2CKo/qPgKgZeMxQbS/VLeHaudmYSllJSA4fC4gLYDRr9yQ7YfHYqs/C4P/lzzcp8Y/mQqMoz7uY4QJiH5/jG09XYi6xcV7VnrDpEn2H/cIZuTZlx+R2JIQAXsGmvVzMraHz8zvTDlvGZOscOX3i+dChzw++rL4lYEZElljRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796886075; c=relaxed/relaxed;
	bh=x/M+CArkYulW5ojcSSl/JQ4Q6l5p8rHRw6IpjAWHIwU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=SiuyBc4gp0HT+yuK9w4qczjkEnIniXJVIh+b6MfeiE59y7qhUQ9LEqAkYBhzcJzXqmYL3lbDDgdCTuzthonesIiyCopxp8K1MomXzE/D4o+WaH34e16bv80wmX+lx0gsv5iy2iqxs6lK9mvLP5f+VhJJrwEVipzFdWhRyM5JL8wIOgn4cT3R2CNqn2aUkIMQ+I7JEOx2gdSjY+rRqPPKeReofj6TP/IO88gI0y+5qGw8//qxnJTNrGFMzpBg+4KbgV12ixIFOCKsZCp+zW7bAqmDF/dTO4ynPBX/4UkJOOfkDKeHzVoHlnV2V49NLIjJBnyLqnfiHAsl6t8eVByrNQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WHAEYgRu; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WHAEYgRu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlNsQ6pJ6z2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:01:14 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JWPNX3495479;
	Thu, 10 Dec 2026 07:00:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=x/M+CA
	rkYulW5ojcSSl/JQ4Q6l5p8rHRw6IpjAWHIwU=; b=WHAEYgRucu4zxxiqwphDdZ
	OpS8Si8be9JzA9p6iPvv0AWTdkR2Z7mSTUWvjP06SFMfdW8RSaof9UBXICXLcyXE
	u3tSUfsxFQYgZXY8ATTs/qUCDDvdgEd8QiIB8msm6itVuLsruS0PxztjVMoEsU4z
	kX7ixx0H4InUreVwROWb9cow5kf0M7po4X2RqoV0bmVGm6/45Y7Pd3YJjzCd3/RE
	zz5G6KDKGu8sAc3fveR7HRn1ior5Ho8uTus6z/wwyoBqIF+rBEkf889JfMP85Oe0
	VE2HAIvpQeVgU+qyWHZOoH3LOBkXUgqhj/q9mXbzSVVmKY4G8w84KEzN3rPbCsTA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78um080-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:51 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6xkQM1674486;
	Thu, 10 Dec 2026 07:00:50 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjray5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:50 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA70nNX19464876
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:00:49 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 271FF5805C;
	Thu, 10 Dec 2026 07:00:49 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5596458060;
	Thu, 10 Dec 2026 07:00:41 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 07:00:40 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Renzo Davoli <renzo@cs.unibo.it>
Cc: Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        =?UTF-8?q?Michal=20Such=C3=A1nek?= <msuchanek@suse.de>,
        Mukesh Kumar Chaurasiya <mkchauras@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Athira Rajeev <atrajeev@linux.ibm.com>,
        Thomas Gleixner <tglx@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
        "Dmitry V . Levin" <ldv@strace.io>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Andrew Morton <akpm@linux-foundation.org>,
        linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] powerpc/syscall: Fix the return value of skipped syscalls
Date: Thu, 10 Dec 2026 12:30:39 +0530
Message-ID: <179688591761.472712.7806347888827086030.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207141239.1912048-1-renzo@cs.unibo.it>
References: <20261207141239.1912048-1-renzo@cs.unibo.it>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXwIcB9likEs12
 JQBr5Pf66zYZL5TUnVZ8GxxWmjDPfwe7bjoDvaRNNsjgbtD6BAoKbKjJozXSeaN5LYEVv/RCPFN
 GZU2qq0pPXlYNROyxY0K2eHbALoJSjAQeszp2Wcs5kn7+XYgOKPdcNE3kzcYDiI9J3/27BuP8p2
 yobZZv4P8Eu2xt3mpuQ10v/HbCPDwih4ldm9n1e3EaqRerTZkc9tUjgRu2DFA6Fm4IP1X28jeu2
 C4xibARNxTP6alExixpOFoy7lflZms+JyCHnxmTONVDlejNCuTPnSX55+LSzdiY3+0Q4S83Efc/
 u5/nnvvqoWhILwkbP1XFUWrWpRKyC65YjHXR7EURZus4VxiPyCn3Xj2rXrxpd/OxxZ3kPEpHmzZ
 5aqDteNMmurPZtGiY1+Cw8/nkKGPTpsvlShpz2jodFO0nH4vFymo12aLv55y/MxO/pyLHIArwVV
 o40i2rLRkpVNCYPpcWg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1a4e23 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=J9TrP7V26wYwURoOF1MA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: b4c0mcKHRUz3dBRWr53rGmN1jASY-Mx8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX0dl8yxcpOOF8
 6w9iFS3eKUCwjfczHt9iRwWXNY8vyE3ULDeuY12xKFiCtZ5zPABeb8ohmjWrCXyQUaWYDmVJaC+
 6TDo6FfZzunzwCcEJhoHxWhi43y37KU=
X-Proofpoint-ORIG-GUID: FunAB8mzsHkmM2nZi40gm8lSOE6EYd2u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 15:12:35 +0100, Renzo Davoli wrote:
> When ptrace or seccomp skip a system call on powerpc, the return value
> they set is lost or the tracer is affected:
> 
>  - syscall_set_return_value() sets TIF_SYSCALL_RET on current, which is
>    the tracer when called through PTRACE_SET_SYSCALL_INFO, so the next
>    system call of the tracer is silently skipped (1/2);
> 
> [...]

Applied to powerpc/next.

[1/2] powerpc/syscall: Remove TIF_SYSCALL_RET
      https://git.kernel.org/powerpc/c/e1d5b0fb8985e74f992857a2f95274f2c38f690e
[2/2] powerpc/syscall: Return the preset value of skipped syscalls
      https://git.kernel.org/powerpc/c/a8230428bbbec9cd42df94a09cb93ee1862da437

cheers

