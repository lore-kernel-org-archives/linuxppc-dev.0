Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5B7606A330
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GYgnbZYA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0lV63b9z2yjg;
	Tue, 15 Dec 2026 00:05:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253510;
	cv=none; b=Nxjk3dyhkd/chBcyGoofNryHLRHaeF2fQWGJQ9WaZwnTZ6lOOQJhO3SjNZet6X+9B0/IpaubQHsJa3YcAcCQrV6GpOmDORj7rnFbXLepjlkqLZMSAg+TJMycHqq8HdGMf4E999lXo3PHD/WVlSjsDivY9jkrP5E5Sy3u4ZiSobDzHcWQO/OBOny2jsAuGl1+8tYNuMT06ynsnyW+6MTq12iXsTQFzH+wYxBGsO38OPeDT+UrAPJPQRWXVP1g0VWzzE/ht7ThY96nletXHZKXa0ciJdb/P7AwZpoxDARrAQg1AQZYFRfKGYMKwh9/e7NB0J023ZkzXFqBqqCNUFrvmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253510; c=relaxed/relaxed;
	bh=lU2YKHsev3ZI2ODq34xJSwPAsPVTHQt90II+gEYhLM4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=StBebU4QoqEYbed76Mt0mazLG1LkMWHo/apvOFHw6ZVcl8rC0d9Zez4NMy8DRtXiGQ9TGDjKcBzDYgnGUXoY5Gdbz+dS82SiTUoV1oyvCi2g0EqMeEVdqzD2+ID+8PxkQybXG/D3o+Nkj4ZvCxLnOWQiFDmwb7KDUo2ikbgIfTsLvXTxJrjagQGK6a4o7iqUITJIs0XOXLLhjUuuYaG6s8pkA0isxCRah4hvyX/q3eGrzspLZHGuEVeiNh7Hwm9+epyWYMc/INwkyqzmRiAuG+21MTfjJbGbc6cTJ4bEc7X4aYjYPc/HE2B42D5KSeA36MtlN1lwxJY9tRIGEmAchg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GYgnbZYA; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GYgnbZYA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0lT6V5Tz2yCr
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:05:09 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUSTj1472123;
	Mon, 14 Dec 2026 13:04:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=lU2YKH
	sev3ZI2ODq34xJSwPAsPVTHQt90II+gEYhLM4=; b=GYgnbZYAoSnabLqVkx1oT7
	Fp0QkUjnfftXyFMp/gfXfWmAKYHdrFKIO2pg/UQnYaciXzYqAXdOU+X/sU4MPqob
	6jTfUgOF9PAE9UeVmu8i4v4AV/hsd1xFIb+enjBw7Li5l3iYwZGnUu0IocPgR5fp
	W1nZGypqdT7DBtiyF4hTnyiZGZ1so5IFxBxVWtbLqKMGSNXhPflNG1OiOhDxbCXf
	w+4BfY9+cbhXlJPduvjnGNe8TF7OsON1TWoBOMIIiP/aF83zg5C7RYSrLJshLqzu
	uBeQ9wVSD8KrPdn+7PkIIV9MarWVz+zoyVpu25/5DBka69DieS2fE19aWmI7G27Q
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw19bh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:54 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJJLj815539;
	Mon, 14 Dec 2026 13:04:54 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ycq5t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:54 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED4rAX5243576
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:04:53 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F008458061;
	Mon, 14 Dec 2026 13:04:52 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8D3D158056;
	Mon, 14 Dec 2026 13:04:48 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:04:48 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Geoff Levand <geoff@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/ps3: Remove dead printf() calls from the bootwrapper
Date: Mon, 14 Dec 2026 18:34:46 +0530
Message-ID: <179725330884.40760.203879446968983122.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261105152737.359236-2-blum@kernel.org>
References: <20261105152737.359236-2-blum@kernel.org>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fe977 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=L5Uwm86lNGJgRHmXA_4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: yGneRRTU0qXP2JkBGH6QTY7H_0PYyNZy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX7dPhEyXRbHMn
 gsjeifEKVAf4ftZBPZBMqE8QYBGn/7cat6cNjxRNmvnx6ynWT1QN8/kFkbHpL6yMCuOee+R8txY
 IMwBHVTOaMRdoUIfoj1pEqkGpbb72PU=
X-Proofpoint-GUID: RsNBKSataw6XrfbVrgiaUf1Tch79y8Le
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX0Enzaqv7H52F
 NEsuDB1yxUjhrJudHW8HNWMjC4jRqLXFbTgieHaa03ALbBA/kC2ON9oQg9TC9avm5pYxoqgI2ak
 mMeJbsDHwk0ohJWdGgsv9yRDT3ICglwfatswEnhaAoMDGNO/0BDYx6lJqJZsRYKa/nOFZ7MPabv
 vgIiaZH40AWOGNPXPEz9IDBp/vWTJIFHh+zIYkuo2NVewQU4MgVapdX4MsKFoatPcwI0TOfh2P/
 RQ29+eneUnADpL8ffRXNikA8/a0IZZkKyFahHLiDVbzcxM2hlDTGS6Qsy79WZx5McICmRmqLSoi
 6ALjCV7Ba6OJQ6Xnfh1Aogbqhw4uimGW1U4fOempQbOYkVyMmcol34njkIF93Vff8iEljf+vDQc
 cI6DCgnZdj4IPEC/pTPR8naZupqUFNBHlqSUmNbRoehn9a05XCWD+7uwWNG2415Qjbgmh7l0+zs
 +PLW5fjq/jjwBaODGPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 05 Nov 2026 16:27:38 +0100, Thorsten Blum wrote:
> The bootwrapper uses an empty console write callback, so its printf()
> calls produce no output. Remove them and the empty ps3_console_write()
> callback. Also leave console_ops.write unset and remove now-unused
> header includes.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/ps3: Remove dead printf() calls from the bootwrapper
      https://git.kernel.org/powerpc/c/aa4738b61aadf513e87bc34c760f52f85e97e515

cheers

