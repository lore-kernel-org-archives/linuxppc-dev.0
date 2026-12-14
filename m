Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BD8606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q6wY0gap
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0mg6Wgjz2y7p;
	Tue, 15 Dec 2026 00:06:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253571;
	cv=none; b=N7DCI0vgrvXGMFKqN48ratiX/s2oovhOG47rNziDRwM+6cU7eJQCHAjIRVQz4JVeKsS0QAot0tjWX5lEuUYl32KGcZfYKzu9/6q5xIJpaftxcAoeWO26YmnXyziEBNQsJC4c6TiPiWn9qqAGGUGvzMFhoTmSDqd82UybGairA5ELT9ak4zdeUbbOFOuVpdEh3liHHZNJfuqUqyhxWvNcAYTkqxOoaMiBiDIlcF/g/u2ihdpCIBPs1qfEZs1Nmx1+d0riqoKeh52NFwkedZzg82Nig7AaBj2W9oLVde/U5tqX0SW/FIHnMIYMj0bBzzwWiXkxxpDpn5MDd3selUBJWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253571; c=relaxed/relaxed;
	bh=fneTM+60CqiMDrTrCUfAzodX29lemg5OKkd5WbYUxq0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=DAEljDxGxkJzy4/HVyIsbN+UfifkkqcrHEDB1tbq1bj13tmLfU39yFk3P2OMxZvoq3f34c52MUItCn6vf8/q74WHs+ttuuuUpvXMGHZyf8hKIcHytpPboF29kQibZUpfypGRJME/Iq1izKiXMeZ7reqFhV87oSd3KhyJra2OvzQg6Q6HTnmjisjejnO5nhYGxjMBDkLpPTpBxkBc0mGa/yOFFRC2pwomLoLYfFOG/s3GdGpIj9bu//awfNagJe2XcZjo+f0HTwqgvo2Szu8uicerJ+DAcYMByZyt45SfAZY6MYSioXP3lxctwRF2jiy7KgrO44hKsZGS1MxnpGlpKA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q6wY0gap; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q6wY0gap;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0mg1c2Hz30WX
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:06:11 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUBuc3997063;
	Mon, 14 Dec 2026 13:06:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=fneTM+
	60CqiMDrTrCUfAzodX29lemg5OKkd5WbYUxq0=; b=q6wY0gapyOzhTI3tRNvEXM
	1p9AQUAQX2efOxJpenTh09RLl6QYOKoOcxGuSoFaj51HSnBgAgBCtV4DHu+wT0MN
	rsj7kWWh0NleAj0Gbci8pKS4VQmG3ElvHT0DCt+BiI3X4Mfxs0YAEuxCSCQ/eZmR
	LcCpjLvtIsYAxyttcTcl+R37jVIHPrv/d0OhqXYD1842MXyT+3fNyYp2BGVQ5Xbj
	IKsvuYAIimBIUxNnAqhi6LC1Zo7lMdwVnHwMLbxL6lqc1m+AYEJjNbGxfrKs0kLB
	TLH9cAw/RsGXQyOMbxW1DgBYM0m/YYj9Y3XhVKlKK1ENeMta/M3YW6bMKnkNNRJQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem9a2q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:06:02 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJfn7083151;
	Mon, 14 Dec 2026 13:06:01 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvd20u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:06:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED56m524904360
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:06 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3F99658062;
	Mon, 14 Dec 2026 13:06:00 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A4AAD58061;
	Mon, 14 Dec 2026 13:05:56 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:56 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Srikar Dronamraju <srikar@linux.ibm.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/7] powerpc/numa: Enable coregroup support for shared LPARs
Date: Mon, 14 Dec 2026 18:35:54 +0530
Message-ID: <179725330886.40760.3523208435338647290.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210055039.876844-9-srikar@linux.ibm.com>
References: <20261210055039.876844-9-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX5wVAYhKnICJr
 i14nJZImA1DphDv9VLABmooMx3B+lRLEdLjKYQr+sQ4Rtpwsk4p4mGlrk2laKZOnmBDG4XeKIqv
 WSfgGwiod/w2EQqL3XkVZAN6BxHt+7A=
X-Proofpoint-GUID: dXUtJKbzHRw5ZCZG2awOfe2U5U0BZ9SB
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1fe9bb cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=Mv6gk2MvYrTHHLz2zuoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: NmxL-B3NuiikFFXH-_j9LAe7IVpsqGEF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2mRzjAedQ/JF
 kunHJpY7dg5/eimEc1wYbgg4nSnFtQG1lpM/QrPxN0G2i1NijvZZ+OfFFcU52UbZvXCKQYJquCg
 DpWwxkgUSu56lYCyWs1ElzLEGNTHty5VpkWhQTsZQj/c4FignXdlBGAFmsDIcEmBofsUsY3rHvs
 6h9DT5KXneYhY5/gj3I4xLEnWWHXJ1OsDSQAlHb3Ag8a0aKbbRDIzlAuHgqwuSp/1qLWjTjK8aS
 fdl+BOFsHMSKrHXaYZucu8vyxwyvX5LrrX27rvgtRqdRhD17Ogotw1vRaMYMIcsL92H3YgCdyT4
 c0/JJv3pqsFhspbZsZPSJz64u1DZsSz2lVZkZrNxV+BcbW9nUy+kb3/f9oF5g4C/dzJJD+yCJKv
 4U9kD7wqvsnhQEWWaazDbHwrhdtez+thoEALIMYPZYrt6yU1Z+ymdgorwy9tciBg96SYszUxVhV
 hx/Cfje68sHM77TxYpg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 11:20:39 +0530, Srikar Dronamraju wrote:
> Coregroup topology is currently disabled for shared LPARs even when
> coregroup information is available through the associativity hierarchy.
> 
> The associativity hierarchy differs between shared and dedicated LPARs.
> For dedicated LPARs, a coregroup level is present when the hierarchy
> extends beyond primary_domain_index + 1. For shared LPARs, the hierarchy
> has one fewer level and coregroup information is available when it
> extends beyond primary_domain_index.
> 
> [...]

Applied to powerpc/next.

[1/7] powerpc/numa: Remove redundant coregroup enablement
      https://git.kernel.org/powerpc/c/c773abb11ed561315a63ed7b22fb88930a957bf5
[2/7] powerpc/numa: Consolidate VPHN associativity lookup
      https://git.kernel.org/powerpc/c/ddbc9c4bcd69fff58349cf883cd6853b20993538
[3/7] powerpc/numa: Factor out coregroup availability check
      https://git.kernel.org/powerpc/c/f1c5bed16066c02b4f2ce1b6b38812ba8782aee7
[4/7] powerpc/numa: Allow coregroup detection when NUMA is disabled
      https://git.kernel.org/powerpc/c/c85110dd1c262171f2c396f8e82f2d133a22d5b0
[5/7] powerpc/numa: Consolidate associativity lookup in parse_numa_properties
      https://git.kernel.org/powerpc/c/6dd1ff21e2f81f2dbbe5f804e2095e0dd9cdecde
[6/7] powerpc/numa: Extract CPU associativity processing into separate function
      https://git.kernel.org/powerpc/c/ba6b78c97bef62d7f3c4a89620c60174c0f7dfdf
[7/7] powerpc/numa: Enable coregroup support for shared LPARs
      https://git.kernel.org/powerpc/c/5daf196f49da6bb50539b609fce12f363f1ff2cf

cheers

