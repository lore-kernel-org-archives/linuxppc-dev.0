Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2255A606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 16:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=csypbLPb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnTds34YZz2yRM;
	Mon, 14 Dec 2026 03:43:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797180209;
	cv=none; b=ib3yXj073lgKggsl8HZ7XOaVcZBOTOEY+7WJ5Q+KVSTbzlGxRORtWTFVefAG5p9Cmc74zBFUGgAvm4ByC5ih+nOh/q1iGIJewh7mgExJjk3JPxjxKu+VWJLbf6sxiBzglmzZGN6+gN6JD3guQ59s0DKKdULJHVBvWLXTlQJEVEqT5v1Bi0IrTkXZWNsldx9J4/5cRjACnDP1sChmm2wSJENEboQfV2hT8n9dda2FhMuGbN2EjUo4C5UIZQdyEVgiN/vYkUXth39JymblmSR4m4Pa0CwTP7Eg9ADz+oA7Ta0spWBwBeKo4SBv7xXxhHExVkvKWqR12OG4NSGYRUm1kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797180209; c=relaxed/relaxed;
	bh=MR+/2CzTdu1uykbgMnqay8H4pHwd9zzqYwPR1pvK50w=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=UxzmvO62kVeXO1ib21cUTIYf2hJUk4TbKX3HpY7E8Az8PLYsmG+M0lDmSSg9fAs5TG6pF4/li51v6lgAmos1Vb9bVp8hesCJOaPwxbqXb9MosQRHxGbZ0Pr6DT6iwoM5cyc4rujEhuQM4wy7273nAmL7mc6SxD7gBU0A3jMUGs3JyboKMjdm2jOz8GHhF1qED7QYfybl5sYppLMTvB8QlezQqApvSIblDh19nWHb5qcWOECVwVHcuexrxEp2CcDW2V4Mv8G6edLK1IMc+nyZi+LicPmIyTDMMKzYl5O7CmltIbjo9Q6M7mevWBUAsId9CZOzcbLGfUiTv6cXLVY2kA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=csypbLPb; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=pavrampu@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=csypbLPb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=pavrampu@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnTdr42dzz2yCr
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 03:43:27 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDAM1952579528;
	Sun, 13 Dec 2026 16:42:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MR+/2C
	zTdu1uykbgMnqay8H4pHwd9zzqYwPR1pvK50w=; b=csypbLPbhui7iHmScGGU8f
	havTQeue4XB3CFgJldfBjBAg68pBKdyIfBnk0vkBnY9HWUBoKKZ3AHIAnXqJD1lk
	5Ga937PRVzfm/iML0nOHECbymMiaoyzdPA1s7PUZ4frXk4+nlWJupJ0xhG9TSLv3
	pcPSIbzezuPGwZwLvr82HzwwHlamXRHBG2XCo8X9TJGGaVszozCR0au1uauWIUVR
	q2cWVJ/uBEsf2JCAHOv+C+FWoGGs5vZaVXt6/0krry77VJy2tRfEFm60cuEWHWdy
	/wAIDRJiadT4CJyHtobK/Hdpi1rG07q8Mb1HIq2W+AUjBNP7ny8iZFGyyIMB0DHw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm58u5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 16:42:47 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDEYrWK2691584;
	Sun, 13 Dec 2026 16:42:47 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpj2um-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 16:42:47 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BDGgjqr27198066
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 16:42:45 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D28F35805E;
	Sun, 13 Dec 2026 16:42:45 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E5F4658052;
	Sun, 13 Dec 2026 16:42:40 +0000 (GMT)
Received: from li-49acbccc-2994-11b2-a85c-d51b89e344f1.ibm.com.com (unknown [9.69.92.108])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 13 Dec 2026 16:42:40 +0000 (GMT)
From: Pavithra <pavrampu@linux.ibm.com>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org, aneesh.kumar@linux.ibm.com,
        chris@chrisdown.name, david@kernel.org, lance.yang@linux.dev,
        linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com,
        mpe@ellerman.id.au, muchun.song@linux.dev, pavrampu@linux.ibm.com,
        qi.zheng@linux.dev, ritesh.list@gmail.com, rppt@kernel.org
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
Date: Sun, 13 Dec 2026 22:12:36 +0530
Message-ID: <20261213164236.450195-1-pavrampu@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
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
Content-Type: text/plain
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1ecb08 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=Uv9NjG45AAAA:20 a=VnNF1IyMAAAA:8
 a=wu4icef_gurl5NWJQMUA:9 a=zgiPjhLxNE0A:10 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: swxe5sOOOE4kKgvcwSztxwZzxvXKpwfi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA2NCBTYWx0ZWRfX8XnLTFb0Oa+8
 MbgVmCw1NdiH7T9LoUtnE2Uq3y13uHX8VnavgbEvwim+rXeBLEmbz8+Xei5MNBh7ozuanf5+Xzc
 Fl2/ia2GKN2bed7Pb3q7ArafImzu2Sg=
X-Proofpoint-GUID: NnNeOjGs3b8Gad7dA9d5fVx21m8obaeH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA2NCBTYWx0ZWRfXyqQTRNw/HR89
 jNiuUYeaDXombOp+OEDyqqDzET8cQqC59gisjDCj9aBRdYQLY6alo5uttHS3kIwGEe7LkVGykfP
 vcJ5ePBwdddTTUJ2FkzDamDdsHDzi9O/H8XeBGOxh0eL0p7vRWUnwSFLQ3qBUzsuIQkIDBkHBMm
 bRJVy5thNLbzZg+3v+a8q7ytbXcxlbaB0elRhOfZvvYp3j8rAqlsBLfTm78pp3hg0PkKi/lZyV/
 yLBsGElfuosEJYuNsS9vKIhaWkpbGDUovld7y+gJkq8uEV5JSysFXAtMfFHDpxUi8vOe25+PGJX
 fOqLwa69O2TBlTUHcCTaFHoHbkBCnDAodxOTONH8Z/aapyJXazlqcbA4gt20MER5y8QJTKXj5Fg
 8A5+ENKUcTUmuFp0obH3+jCtqunVB1y7L3lBjqrEvL+D1VM5DOSjwSvedsSmzFMc02sgag6aSyp
 AANe67+LQ3PJ4o7VK/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130064
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on P10 and P11 (ppc64le)

Test configurations validated:
  Page sizes : 64K, 2MB hugepage, 1GB hugepage
  LMB: 256MB, 1GB, 4GB

Test suites run:
  - LTP hugetlb tests
  - mm selftests (tools/testing/selftests/mm)
  - ndctl test suite via avocado (--map=mem and --map=dev,
    2MB and 1GB alignment)
    https://github.com/avocado-framework-tests/avocado-misc-tests/blob/master/memory/ndctl.py
  - Memory savings validation with 1GB alignment
  - Hash mode basic pmem tests
  - memory dlpar

No issues observed. Thanks for the patches.

Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>

