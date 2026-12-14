Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A17606A329
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D1kPr5BW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0ls3fLZz3c9q;
	Tue, 15 Dec 2026 00:05:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253529;
	cv=none; b=jRioGM5BOFHjQCLlPHF9s5YgDe4Zc26gYf32WLY4rZiauMGGzCdX54SthFcVP2JlGOFEKUzrC9VfvxEcX8JVl/T3DgghxQHMLKmivFmwlbQ6pWG7Xb/+31HZy1ZbHxCX1I+EfZ57uJ6epAmpUB7Gr63uw3xEI3vsB3nj5kKiRtMMWE+j9fjvPF1dqn//yTv93DeWiqx2K/RySdr8kWDJ2SwNAd92+SYmX/FJWijRhKZwl8UR5GpLoo3BkT8eC75Idor1jglICVn/sJDW+vcGQfWZGAYb+vgyPvuN1nlzdibH60dLSFb3g2NNRgwbdRH4LqoQCMmBZz+UUPSm0tRWAw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253529; c=relaxed/relaxed;
	bh=eCTXGNdevs7dOYOvc+qjyPLKZGMbIvIPt9OUmoT+LTA=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=emaCwHaGFn6Zvow4+pewvswD2IrbZCN8/GbwHAcM6rhgcQuKXuN6DHYZgrhZv0ucqitEGkGtTZ/ykiyU9ohk56nit5CiP4OdNg8jS+NBJB6JZqeV6gastwH9FGca7UbJ0OX+iaMQXcfAoPEGWmM6qgbahqQgUdTQs1H1nwPdOlgWGzn+ikcsQxJamsP9FDRbKU1mGbcpDHA1pBTWMjKV1dP+sxiHeCl+JK5YtabpETPjuO/yuMUxvhZaL+7SZdrxdQfsltxMELhI0RU512SsVojWn/ihcqHoUk1NkfGXNKjiTJmdPaCFDbFbCHujGgM96xi9IBPlXCLWZCsCOsEnrw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D1kPr5BW; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D1kPr5BW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0lr1VsPz30DH
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:05:28 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUBJU1612952;
	Mon, 14 Dec 2026 13:05:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=eCTXGN
	devs7dOYOvc+qjyPLKZGMbIvIPt9OUmoT+LTA=; b=D1kPr5BW0IRGEDsME9jswD
	DKbrcr6cANuDV6IxoMlesw6oYJPDWsZeODnG6++nJ/+yH/+v58aTtg23+jwEjQXM
	qtLSP2jBDXqo4zy0vJrdXYYBux73aQH3vnUu+9shqJd+gE+xQfTSpmmiaWqtdtxo
	aA3Ez/YYxTYpRl93cnyjWPYMTOoaKgeBH6vhgXNoTwuK1G+4q0MA1TmNMj4Z1MlX
	LNsGFXjYwvpr0Dn0lZxqZC9aOIwFYvmHBn/MfHAum5zUY510bCfZnkGF/qlOyz80
	HQcaP2qtrxXQtp2XSdFgB5zen3sVTESTjChXE/StwfiUnys4YcA3BQ+fQNZQq55A
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpdrh7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:18 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJKLM696951;
	Mon, 14 Dec 2026 13:05:17 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpn3q6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:17 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED5GIU31261126
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:17 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 951145806E;
	Mon, 14 Dec 2026 13:05:16 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6E35958065;
	Mon, 14 Dec 2026 13:05:12 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:12 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
        Ethan Nelson-Moore <enelsonmoore@gmail.com>
Subject: Re: [PATCH] powerpc: remove unused audit_32.h header
Date: Mon, 14 Dec 2026 18:35:10 +0530
Message-ID: <179725330893.40760.5310173505695659694.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260918030810.420490-1-enelsonmoore@gmail.com>
References: <20260918030810.420490-1-enelsonmoore@gmail.com>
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
X-Proofpoint-GUID: 4mhr1cKZuJkgjjhvT92JRUs9kMnxYE4I
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1fe98e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=PAJgU7hDY9esBXLfeMoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX6zwDXe1eumOf
 DwZRS47KkxnprYwR7HJjvcDd0MxluFnYqk/CEhHLCcsBapjEibgvG98iFh8V8lEDdyBgl4VropT
 eH1WvsULr3sW4CSfuQL2hxQQNmpB1Us=
X-Proofpoint-ORIG-GUID: 7b5zKVWAbgfLeSDkqoSaYLsCzRoQk5j9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXyd4PLJxYaq2U
 mSf/3MTuHvLp6XaOoRzO/U9Qad8hvQ0Qb0p9NNMLCag3CilWe2OqYzHR8AwmQgkMaTzYCyxtJ9J
 A72HWRje+gxeisEu2z/IxZyzLjvc7PU2ORPCn4TX4Z1JKfJ6d7oLLk8VbfvSJpsheWfIZjhuPMK
 hGqP6Fe5GzRLNZBbGqv671Kb2IAGtmXkIFgqbchukGNcXPSW83pLakhg9TJRmfNQ77/cDSMn2dt
 SsgDU4O3V6Ga+NlzB8jWrvGhvmp9t/9CeA1btJrG6mgmOWO8pKIJcluqjpnwYjJIj7RqlgQb18k
 MntNDhSdotaFQr4QkVNOudTTSZE3zBvgTSwW6k3H2nBj8p4s4PRtYVFrZZXwWK/9ZqW52owgiE4
 ET9hCtFiRO3fuhNVL98bjkBzKz+KkiEIAVLW73bVTfJU2AixtzcOfT4E/481w02fvQhqBdcCBIV
 sP2oX5GwfE10chDnOmQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Sep 2026 20:08:04 -0700, Ethan Nelson-Moore wrote:
> The last use of arch/powerpc/kernel/audit_32.h was removed in
> commit f26ad12356a2 ("powerpc/audit: Convert powerpc to
> AUDIT_ARCH_COMPAT_GENERIC"), but it was left behind. Remove it.
> 
> 

Applied to powerpc/next.

[1/1] powerpc: remove unused audit_32.h header
      https://git.kernel.org/powerpc/c/315f9a1cfc2b526fd48209ca7d1bea4cdc8e2398

cheers

