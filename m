Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BD6606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b9X0qri8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlNrV74PQz2yfR;
	Thu, 10 Dec 2026 18:00:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796886026;
	cv=none; b=Sves8vAk0zBxpz0TxU2z6t5GpZOaVukg1+BQk4D5SWz/KeC4WNk1RaKxC6BLfM9F3pc3Wu6laHTjcV0LFqZ0gi/1NZcU1P7IV+14c5LwUpxMmkq2QAi7rnJbS8VCOdb4gcUzckygBN5e/IkFi9uZHs1HCNErvkbtqg/X9JgWx2VmDHqWw924NMvUW7JykTKHK6zomP0W4nx0jR+rd3jqCbLStvZplVs/oo8/gvThee1v4Lu97/jKxzwsqXau+UkvEYHgQJggFfL0XyVn1hQLbj5+mjCOOddxEMUGmK6k7TcvP5//3HC0RcvbA737J01ArJ6OKsoxmaxlbn+D4btZog==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796886026; c=relaxed/relaxed;
	bh=emSXu8fh1cyiuwgoLsK2Z8ARJwge4bymW8xILqZc2nQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=T4Z9Mm7TRc8/3+YlDWfn9alhzuiCc0tpecieKSiND1XLbeHgbskDY/sLHylfbPLQjTvpuo8S7SUFp4kifBW6TtMGwZXXun/opyYRblLxtEmC+NRh3HIsCXHXQtLR9HlniJFJFryUokVVUe7R+F9zcr/OkCvdozMELr3V5uikYWU32APlnQ8P6xzXH4k4KDN8Q6yHKRK86Dz90HvvTZemncGnd3hKL0EuTgIijDmMGrT1dOS96sd6z1UNkbijPs5LlyGsfNOtGBhtRcZFZO7BzNFlQq++TCn8TyDYeUBACAO8HSl0F3WrfCNtQWlnb6nQtwgZ8M4WqzJz6lOL0FqR7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b9X0qri8; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b9X0qri8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlNrV1SBbz2xnh
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:00:25 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Lu2lG3495162;
	Thu, 10 Dec 2026 07:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=emSXu8
	fh1cyiuwgoLsK2Z8ARJwge4bymW8xILqZc2nQ=; b=b9X0qri8mHJcfTEf9r7qoX
	dCGI/4WF2kB3z4iokTG3OvaGsZEfa2YroRJI/ZWYp9AtE/sCB8LcVdGm9HKT6bc6
	yk8Je8XrKdbqZkREEaMHxrUcgJm8IOD4AGw8Y6JxuYVzOQ4LNfH34kW7zcBOjfta
	EXmLFthUFGRJJ41FYARqGpBAi4jgUHs/Zn2nkSoFAHLITTVVMvp0On7VnaZFWgCf
	Q+ATkmp8YlqQXEsAWxTXS86B2EJpDO/A5eaemUb9PxA0Vhe9u9AqGsLDisfNSgZg
	uAAA3eIRkvtbaAt1bB4mqQuwWdE13eqe+iwxp4N9Gbe68LoQjYvDkmLEamGJaBBA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qmdy4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:10 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA21YYB656036;
	Thu, 10 Dec 2026 07:00:09 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84p2h9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:09 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA7095r23659066
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:00:09 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DE4DD58073;
	Thu, 10 Dec 2026 07:00:08 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AB0175806F;
	Thu, 10 Dec 2026 07:00:04 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 07:00:04 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Scott Wood <oss@buserror.net>, Pengpeng Hou <hppiscas@163.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] powerpc/85xx: mpc85xx_rdb: use IS_ENABLED() for UCC_GETH and SERIAL_QE
Date: Thu, 10 Dec 2026 12:30:02 +0530
Message-ID: <179688591769.472712.8212426235124046936.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179635177244.74470.16169435946819783993@163.com>
References: <179635177244.74470.16169435946819783993@163.com>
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
X-Proofpoint-ORIG-GUID: CYphUKJ5X8UYuKzGjkveuY_R7kmLMxG2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXwytrsvfo32ux
 +UhujlkjB5yoy6Cx4KyVR9byxo5BHVfOpYpPelRABXdxNakHpP+JeLA+cHR+N3Mqcs952RIk4Ac
 wNMlWxtjhEJtmgFSst5/NjTFmKstTbZCFgkgJkqRv0ZzDFJcxDipHvegjBW7fzUMNNqdusKycs7
 BvoMM3HlmCm++RibsNBe4GJk+hUrk2+VaDZKXlfn1FJRtsdgXG0dkEzxhAWrlFPx6RNejoA1ADa
 QjICfGqg7fQdSNulP1QfqhRbm36TuHaPtDPxb96j3MWOFJCtyWTu9gBJLB4bqvkXya0aqekkmtL
 mxap9SUaewkP/a4QIxIuyuvhtzX0TVa42+ExRGjB6hojri4UWoCvQ4841nANT3nl2sS76jGTVi4
 UTPJsRMxmBaRkty/1kLTz7bY/NvoL5Myyz0zzXNjqGPtMnE1/ryLbBlt17evC35NHaSGCSjPvSv
 /2N8vC7pbUNpNXWALZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX0lm6XNOZgLIY
 HslCW8m00L/WN1hYxpPRF4uXr3pj1g0MGwPOE/DFGnnb0sckEJbVhFu00RawGtFYGBYp2172o+4
 ipbAXWfi5a0UNFKW7lFMV2E2NaQejmk=
X-Proofpoint-GUID: MohcQSFYF0riJGj2NgwfKNmNyOwY5BRs
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a4dfa cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=W4usXiaPm8litloIty8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100027
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 10:36:12 +0800, Pengpeng Hou wrote:
> On MPC85xx RDB the board configures QE pin multiplexing before the
> Ethernet or serial driver probes. The setup is omitted when the
> corresponding driver options are modular.
> 
> Use IS_ENABLED for the board-side decision. Leave the machine and
> register mapping checks intact.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/85xx: mpc85xx_rdb: use IS_ENABLED() for UCC_GETH and SERIAL_QE
      https://git.kernel.org/powerpc/c/6d27df267792deffced6d99466e33d20608cebe4

cheers

