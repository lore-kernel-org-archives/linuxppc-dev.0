Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F9D606A32F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VPbS4TDD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdNYw0SdVz2yKn;
	Mon, 30 Nov 2026 23:27:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796041620;
	cv=none; b=UZo5JYTNE1EEEn2G3GyAyCBk+l21WaL2N0HhZtnWQsM/ANzwjA4zcIlibafHwv7jVKsPDXLW6aoKwfvQcGJsGCCT/Dytho317KeThr0X33sMShucB6c/w5cDmzhf+9h+o1oqbY7gi+CSagDj9f0JP2e0Jg0r/xi3F+KUZxdxZr20LHCjHdpUaSe9Hd3tIqFwx7wYf5vCqJC+EgZAVjB01A715qCbGSdhdM7dm4UB5htssSpGCJP/cM+UKO1zou9xEM6TiAwRx3N+zR+AWrZkYb/0izmvBQf5OhORf5+ApZaobi+/dXzxSI/OMkC1K5z6ACUswJ6PYyB4i+c8Brd5BA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796041620; c=relaxed/relaxed;
	bh=HLYmexQv62cq5qSXhicZLinhc4j8saGc9SyTVBalTLc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=AGlXdI8DWj2z7KPRj99Iyl2HP7D1jCP9UH+APnOXCCaHHKq5iat3/+yyL7SYEWEKLlNNMu+VdNwvMXY3ed+3yl2iRg4d+AjEwSShaxPszpZ2wjkiS+JFC97F+o55sEsVPXV30c9gcvAj/HjTl3MU1iJXfXTm3kxQml6kwyOxPTcRB0pQH/h1BF/1//JG+Qhk8ZFGicdXD1gqKDE0MUUjY6XWjcJk0+xzTRw8hQMFBJHYFf1ebJs+X2oBemQNEYhLmHg3LpHvENsfuNWkI8hGM3NYNow94jbGoGWbqsLaaIusrbEM+HpXmmnb0OFBBzAbHXjiVDIVDp1VixBZRtU9TA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VPbS4TDD; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VPbS4TDD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdNYv1f5Xz2yHD
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 23:26:59 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Ysdg1538807;
	Mon, 30 Nov 2026 12:26:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=HLYmex
	Qv62cq5qSXhicZLinhc4j8saGc9SyTVBalTLc=; b=VPbS4TDDkbEJTGLJTbiBvW
	u2u7WqmLzqgza3mj6+TjJjJb0KsVl1MeO/lCzMF1K7XPjiWraggI0kBCuJqokpyq
	lGPspFMenlpQsK6rAVjetmwnlVdxE5vOYKkee1ewepcwxgSRZhAXxDa1u34YirbY
	wpWkGIquT9vDQ9GZOc5agb+Ac+2zwKxcRxG9C5Khsj5DjDMk+sZJURe7tp6HLIjd
	WXephDY4KUc4LmCGntOm+EANP47VSb7wnt02jmUirvX3g6FnU+5/6ak1VKKeIn5v
	zIT7V1pKrhyNFAo3v1nkUsDGsGA0wRJPD6jHk18o4oOT58KqAP2FFcHHzMq18pEA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchff1n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:36 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YIjq3927112;
	Mon, 30 Nov 2026 12:26:35 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j899s50rq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:35 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUCQW1h16515544
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 12:26:32 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 32AE920043;
	Mon, 30 Nov 2026 12:26:32 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5767F20040;
	Mon, 30 Nov 2026 12:26:30 +0000 (GMT)
Received: from Linuxdev.ibmuc.com (unknown [9.43.87.11])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 12:26:30 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, Jyoti Gupta <jyoti@linux.ibm.com>
Cc: npiggin@gmail.com, chleroy@kernel.org, sshegde@linux.ibm.com,
        oss@buserror.net, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3] powerpc: Fix missing of_node_put() calls
Date: Mon, 30 Nov 2026 17:56:29 +0530
Message-ID: <179604151703.510846.11282562980951309266.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261120110648.333973-1-jyoti@linux.ibm.com>
References: <20261120110648.333973-1-jyoti@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX09BA2jcdFIip
 5/3tdzbbuDM2uNTXZVjtP3qQkqkzGIZss2ZePJVgP3yhQPTf/0m17MWKoqVkwVF019kM/2s/dRX
 KET+4A4Ne/G6hvl4fJ0rDdELvLjljZ9hBE4Wizzwcc5TFQ1qxg6Sg1/+Khy3zWbyScT0M52wpWK
 DHWl5IWRP4b2Q16XpSTRFxiOnibuBjwRLbIA9WQuhHxiHNCe2tut+HK3rH4MUnOySIXOAdQNtUz
 RiOOLWlGk3UiaBvzmNbOM7etbhVA6NSeE2fgeqI2fbXHm+gFvfhSfeRXT0WllWIJlpHwH3dlYCR
 EY13cIkXcs7JISfFhVNoWyIOWpESqVKcXcYAouf0X1xhds5mzZzPX4mC2ZeNO0UG5op01BZ4YE7
 rn6Q2y3cjrugjxwFpu6dlK4G50mnox0zGHSGC4nbQMOGk40z+Vbk1O2WfX5cNG96QXoCwxCn0F0
 ZDwEGY4th9jY8bXgaiA==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0d6b7d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=mXNm-wJikMwytiP0F2EA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: mOYVUSYCp5okLqYq7nx6FynTLLTDgChE
X-Proofpoint-GUID: TMsSUUMIIuGf4yOt1oUAIatUaxTCSsAO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX1C2R4gfPIXxS
 KwvZBl4k+clerlbrHS5nJw2Cd6ES9BJv9cMXvuFxyJRlk9puQgXQVfZGACK5kG1Trnc234+mI+5
 SVwsXM4OMZBTlWQAzWrbauRBifC/Vv0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 16:36:48 +0530, Jyoti Gupta wrote:
> Several PowerPC code paths acquire device tree node references but fail
> to drop them on error paths, early exits.
> 
> Add the missing of_node_put() calls across PowerPC platform to ensure
> proper device node reference counting.
> 
> These changes prevent device node reference leaks and improve overall
> resource management in PowerPC code.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc: Fix missing of_node_put() calls
      https://git.kernel.org/powerpc/c/36c9d97c53704a3b8e4443b70d6a22be0952f038

cheers

