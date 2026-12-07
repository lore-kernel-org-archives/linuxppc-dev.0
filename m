Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BC0606A680
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PARsiBn6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjdf06Ggkz2yDm;
	Mon, 07 Dec 2026 21:30:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796639416;
	cv=none; b=RS7XmnY1bKmlDwmBeyqvTLYCnOxMXKkzNZaLuGRruBuy61CPdcIyBctYHbW0ILo9YnEWhxesF33+D+kxgVMuI9ssV15p1pD9l6AnmYE7j4LqnIYAGVwUsPF7Jtr7UlgnVJBLv6KzQ9sZtIn9eoTVgKJk7Ic/1iiEcMqW0LC+PaX1exN5vsiviNoTHXg9aTzRhKxIJLJHFto3NEPW8cjxJLKkMCyjTiZvw1x/5DdeuPBGTHzkMTzzOisLPtaRkKH/xuEXct+VqoYaCKw2hDyJGnK7YmIbBf+ikmf1k3VwCOcUs8+TJvOFflnQkwVZ4mqh5b9/Eu5DR54Ga/a4+Z6yQA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796639416; c=relaxed/relaxed;
	bh=WriD0mficX5kx21gUR3jmqY66U6Duze+TlS460LfmX0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=BQRFVGSU1VYzwXPXi5s0ZV6GUv6SUCzuK1qEc+LjkkSDp3H6osai7kXF0MuOgO1cwtQguXhHus8rLL+NEWQRaYsjshIQ74iafnuQ2qjV66oUYvfX/WlfFhcJ/mJR/NtIHPbFn4om6M5EythUDMtki4zGfKXzyBhkY04gknEBHQ1s0aeb3K3HHlpQAUVnhTU1ZkFnwhidkLhGR55rElZK5z+idaquTP0dPaVEs6yLP7ENJtX7ycJHVARV1KuaBXCQvtV8HJYpsfnvI+bdNTJAbB+wcLI5ijKjLPubL+TRNWi235+M+pAG3CLeD09DJL9YeWPP4cAbJBVLhhHFszvgSg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PARsiBn6; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PARsiBn6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjdf01gkkz3bfP
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 21:30:16 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770LVk1501112;
	Mon, 7 Dec 2026 10:30:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=WriD0m
	ficX5kx21gUR3jmqY66U6Duze+TlS460LfmX0=; b=PARsiBn6Bcp2FfYI7wEOhd
	NdlMpsSdQLYyQSuhUTetwD/TrhAtKHnx0ALZBRnTzYG+Tkoy+LTHhF4ifgUikaTn
	Gyg0JGzDQsC3d5sVtJPleVpUWrrxN01hAJ26iH8hpaxnkADByShs7gPqvJNR4S1V
	o9VzQqchfqwX8vG0iUCZ22L2ucAuOwW6kUqdXkY8KS8i5yW87i6MuNl+hnAy2xZM
	ejV9XWUHc/PfvOXW5Cpm7V1IZf1/W/vdsVmmXO5hyvlElHgxpgN4lgoBByJHrKWx
	z9w6l9eLaP+kotijjSroy7WteGDOQvAiEsYR4auXKPtMM2JE4Bx3RlHpHLW8Rg3A
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3r6qp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:30:07 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nJt72149991;
	Mon, 7 Dec 2026 10:30:06 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxmdfx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:30:06 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7AU55x15991300
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:30:05 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6E2715805F;
	Mon,  7 Dec 2026 10:30:05 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F352258054;
	Mon,  7 Dec 2026 10:30:00 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.32.167])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:30:00 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
        linux-kernel@vger.kernel.org, chleroy@kernel.org,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
Subject: Re: [PATCHv4 0/4] powerpc: Misc fixes for debug kernel splats
Date: Mon,  7 Dec 2026 15:59:59 +0530
Message-ID: <179663924631.701723.6859018701434334219.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795603946.git.ritesh.list@gmail.com>
References: <cover.1795603946.git.ritesh.list@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXz1qffqpR5h1t
 +6i4YLH58sq4VFuQWGAL3JJy84U9zqb1lM+Boi1RCHyfzVdZli8vwjvFwVDo24aF7lFmBxRpsLl
 k4XbcSYGB0oQULJXhQ5Q4xlS3sqMNemqob7wuY6j6/tQBaGDmctB+87U3zwPkUHo6lm5j4EDa6f
 33R/GnRNr/CV+XCZ7+ujBGeq8M7jNxk7NVlwCK/rfOFlzcvX3UV2IVzWI78s5yaTakX4Zd/eNi/
 0vv6B1g5hOnC/CPxvHDZDl/N7El5I4c2R31dzIeWIlGzQoeM5lbufefz9wTzMgbB0FQSH+imjjf
 AZ+hjCp+cfogHc/fAJPSmi+VHboMrM7nQ/RvWAlOOZJOCifZBXRoztXrvwWlN/Z3y69uTrKa6sY
 QR5OSD0E0Po078s4oBEDFtR0HA+7dBQcV+uKeEP8RPyTUKrIoEGK1PlHYJ4eVodpeqTgWpK4JNp
 IfD7QVVlCXClCV9/AJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX3ZV/1hkGkNPB
 uAEBVSZVMf0i4zxYXPyvuje4/sgoBSGptUaEJ3Duur/MutoqR/mA7g/D176vguUl4pL21TvhP51
 vx5rh2x1JkmBRg+MqmRNLXFqy7n4FGI=
X-Proofpoint-GUID: IbWWjcdc5_JCDHVWscWr4r0U3WpbfJ-X
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b168aaf cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=Js0u_j2do3_5enLTTDQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: bEC617XE396HbrK9Bt-HOIXzrKvOW3kM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 16:56:02 +0530, Ritesh Harjani (IBM) wrote:
> Enabling debug options like PROVE_LOCKING, DEBUG_PREEMPT and
> DEBUG_ATOMIC_SLEEP on powerpc64 showed these warnings.
> 
> Main motivation for me to look into this was - many folks internally reported
> that after generic entry/exit feature, they aren't able to use lockdep because
> of the warning splat it generates during boot, after which lockdep gets
> disabled.
> 
> [...]

Applied to powerpc/next.

[1/4] powerpc/64: Leave lockdep hardirq context around replayed interrupts
      https://git.kernel.org/powerpc/c/2a1d5fadcf6989956f9c4885c3451864cf0db560
[2/4] powerpc/watchdog: Disable preemption in arch_touch_nmi_watchdog()
      https://git.kernel.org/powerpc/c/6cde1bd25c97da4745db565af0bbe326f2405750
[3/4] powerpc/kvm-hv-pmu: Don't allocate gsm/gsb GFP_KERNEL allocations under spinlock
      https://git.kernel.org/powerpc/c/aab3ed5e75eef3831f601bbbf47a026478b20a4f
[4/4] powerpc/kvm-hv-pmu: Free hostwide stats buffers if perf_pmu_register() fails
      https://git.kernel.org/powerpc/c/160face252b64f78a4bf90e081880a7aa09c7d4b

cheers

