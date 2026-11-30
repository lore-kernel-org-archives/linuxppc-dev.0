Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BC8606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BSflz85u
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdNZ20mTnz2yMk;
	Mon, 30 Nov 2026 23:27:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796041626;
	cv=none; b=l1tc4gFeXlHYwWc6QHBbb6wyR8GO8rLsePkVHteAlas1CYweuymFfwLHjCvfMxk9wIT9abCjvvbz/HDsTlHrXBJ53jACsr6f3BxrM0NacNgUjDDIwIq8nXctTgSQETcx8aS5pJfJ2JtVGv/UZfePwjtykFuLbL31x9kkOt2Y8rFsjQn53IHWKO/uc4udS1DYKeux3NRabv49o6fVxQrsgdzKhi6vLBBd0vwCSK1inrloLlrpOVghsJddwCKoh9vM9Lo9XUm4WjqZ606u9EakG7GzWKAN+TCxeZNMiWDbyooZGoj/5VfKjdtAdVh7GVvnqTMDtTHh5GQTj+ng4+IQ/g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796041626; c=relaxed/relaxed;
	bh=2DPSOYBLVrrKiPaEqg8VglAXMDovxaoV5sfQ0vTI4EQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Gi85BSU4mIjbAKgJA+uHvKKlmgqi+AmeGMfwikPmfSHBULgwOBCWfGUeUSMWQG9M1+O8aS9e2C6YA51748Ug2CEH1D0qaxHotwX/zRr2reg2DEF5zGazS55qsvhhyFMq7Em/LoUAZd/9sMk1y/5V2ig+l35eQvZd6T5Fk0n3lM9HpksAJPX4fBf0O5kiViDwhrw6B2v8JCUiB/OeNlEeVTXVzg3niO4fX9U8N5GobIk4TgoxchBeqQy9+V10kNCMNx1gMTzEzCOXM4gb81TVlf0jWScFyJyh99SCwOwwv5erq1ijzRhTTm0Cw2o4y5dPYl3RgVP3aBVqalBf3ietXA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BSflz85u; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BSflz85u;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdNZ12Q26z2yHD
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 23:27:05 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Ycnk2931917;
	Mon, 30 Nov 2026 12:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=2DPSOY
	BLVrrKiPaEqg8VglAXMDovxaoV5sfQ0vTI4EQ=; b=BSflz85ujxJ04YBKmaOm4p
	FwFyKkHwN3RY1/o4BqvpONIVh2W1RRjiKpYHW0aRt6h4SkmvmFBb9WWeZVVby77Z
	RkPgRO+JZ/MwBuU3NlCYFM4XdYTX8YuuMDA0sV5tzQVvuOiyHXNzYguPQOz7/pTY
	KKRQy1rVyJdHsMNNIAueYg050J6wNn+z+ZHAfXo0mpGaEwSlmemapWWK8NYWLJ7b
	xfuCyvblB8tei6rDCpghaim9lTtNBD7/JnETWagKgCF05Br70VYiB7kQNFjn59uW
	GucVal6yC+Cjg1nOV2ux5kvrW5v/rhDl9eWVeTAw5xAsaWRxOd2CxsghRFSopCjw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf3qr1v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:45 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YR4q2857296;
	Mon, 30 Nov 2026 12:26:45 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8bggcnmy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:45 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUCQfqD39715264
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 12:26:41 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 67FB820043;
	Mon, 30 Nov 2026 12:26:41 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 362A420040;
	Mon, 30 Nov 2026 12:26:37 +0000 (GMT)
Received: from Linuxdev.ibmuc.com (unknown [9.43.87.11])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 12:26:36 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, Michal Suchanek <msuchanek@suse.de>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, Kees Cook <kees@kernel.org>,
        Andy Lutomirski <luto@amacapital.net>, Will Drewry <wad@chromium.org>,
        "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>,
        "Bernhard M. Wiedemann" <bwiedemann@suse.de>,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] powerpc: Restore all registers after a traced syscall again
Date: Mon, 30 Nov 2026 17:56:36 +0530
Message-ID: <179604151701.510846.3596282611295794561.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <961c058f3f3e03045552186c083a68a0fde3f43f.1791975972.git.msuchanek@suse.de>
References: <961c058f3f3e03045552186c083a68a0fde3f43f.1791975972.git.msuchanek@suse.de>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX8fgZBJCj6aIE
 hBTFbTZn7DdU2ruvrQ4ZZ0mNsEBV7uc9HgFaYQ8POocxVg9LlnjS5o/eKeFUr9jzt3CqmtHKdYv
 f5U8VMuRhc1CKH3P+ZRMjXEA6/Tj3AU=
X-Proofpoint-ORIG-GUID: cyE2mX_yuPdNjUnup2oF-mM1W7_THdXO
X-Proofpoint-GUID: ioVvb5XFy0jG7KlAf4L6rGW6BoKAclXe
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0d6b86 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=c-BUV6-UA9RXfy5hkpwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXxsZhKRZRDjjF
 /hrgQHnLKbpWSmHy2qUeXs6Gi3jlZ3jdwMY4S/P93tO8rvnnBkRSWLUbrsNvS2ADMxeuVZXdsyx
 ytN3HquScrrLRnms7E/4T8UDNi2CzF/OxkDlMp8SZ1rHBVxqNamsxkrPIwB0D3hEZ4G3Q+t0jm9
 2ilc1xKHwPj6abLMlQH085YrJXy8hUX3T9yPlw/vhyW4BCHIQJCxWuHUMQHVypV20f8xOWR7yap
 jLK3ejKNR1eQKEi6yKAltE/Ouiyj311tgARaBMnJ3OUTn53b7BI3VlJkC23Rrq25Oo0qzFmlYKy
 TOpanlW+9qmCeZ0Kr7vYKEF0j7cZHVHl1asWozmNwmwgZqnkba1cNGU389x+6ZawhrGenRykEEU
 FninDO5hqADqSAlUauRItnVjOljRrMhA0OW9d7vZrcg2qamToevydoI5f2n2QZCwpj+NC7AjDDN
 BFfWur+60w8RolD9DoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 14 Oct 2026 13:06:51 +0200, Michal Suchanek wrote:
> syscall_exit_prepare() asks the exit assembly to reload all GPRs, CTR
> and XER from pt_regs only if the thread flags contain any of the flags
> in _TIF_SYSCALL_DOTRACE. With the new entry code based GENERIC_ENTRY the
> flags are no longer set.
> 
> This breaks tracers that modify a stopped syscall, for example ones that
> re-execute the syscall instruction by moving the NIP back by 4 at the
> syscall-exit stop with the syscall number put back into r0: the sc then
> runs with r0 = 0, which is __NR_restart_syscall. dettrace fails like
> this with "No filter rule for system call: restart_syscall". A tracer
> that writes r4 at the syscall-exit stop of an sc sees the tracee
> continue with r4 = 0 instead; with a 7.1 kernel both work.
> 
> [...]

Applied to powerpc/next.

[1/2] powerpc: Restore all registers after a traced syscall again
      https://git.kernel.org/powerpc/c/ddb295763e25062636b81caf4dcad61f924e5618
[2/2] powerpc: Remove unused thread info flags
      https://git.kernel.org/powerpc/c/378d5f96ab4d0a9ffc1a1db1dd5727bf46b55f70

cheers

