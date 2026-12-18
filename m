Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C27606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c/BdoDAt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrg9q6BdXz2yYs;
	Sat, 19 Dec 2026 08:03:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797627823;
	cv=none; b=VRRpSfkHrghUkjqoEva8NYVjNYfL/jnuvcVhCWpQ670Jo21R25dzOrhI+gue2wxbz2h1bqG5YgL0+yhNY9GnZta5UYNZ+Kn6iPcfN2fGhSAFs06e8A8g5zYjdPrmi4+IFeX/CRidBRs9qvdqa0oOxD7uLfVhuHukPHCIv67EF/srqci+3+plGqwMax9OqNaCyhxDkfQePkS+ttl+ZmyGzza6h1w8CajqEsn/vsUSnTyR6JYimfapQt6KQUHKQuota+X1skTRjBxSQBU9DKKQdrhmSLk5M3EqTe6+quVynVg/I3+shR2s259LbtqCJr1UFYVtcZE+DMZ6fjEQPoLWbw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797627823; c=relaxed/relaxed;
	bh=XFEm+gupkv4UE9C0DsqPMwzp9wQj0wdErxNX+e4KoDg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=kJkCkjWPDNxu9zpN8d3wKgsriEjmkRv2+hkFVto4oJ3xbndkWWeWszQFmhSW3iM6NaNgZb4gIh1DrLhidN0VX08rrFFfBFQzIk4IykCtY7TIRtl4mvMxAR4GtEUWU3FzA/O+wmIv1ggufrU3IZo0RmZi7TjsUr0Ns7sf2npnRPjLdBcHpFhhKgrkCAUHClFGRiVPNHLwPau11/zXEQ9JsmW4MeqauUGlt64RtSkvVRjQjk+xrmeTKgMlNDL4jBcWd/Cm8v8ocm+l+gECq+LNIEWlSrN/eTSnkeQ6LD4U1gWtPX+sT1uzSj8+E+XjNLyrCgg/NB4EvOI0f5jtvIFS/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c/BdoDAt; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=pavrampu@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c/BdoDAt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=pavrampu@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrg9q1XtWz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 08:03:42 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJUFIO533467;
	Fri, 18 Dec 2026 21:03:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=XFEm+g
	upkv4UE9C0DsqPMwzp9wQj0wdErxNX+e4KoDg=; b=c/BdoDAtziNnZMkW0obCKk
	QwsfE8QqGv8jFp8FzuxSiVfjvNDpLThjwZ5ZbFj3R6Or8TVzpk9ivRya0uHc0McT
	tBo4tr++2TFylHwM5rtfKqKmnDeq4cL0CPbxsSJyT9pGytbfqu2krq2NeygDQiXA
	NsQD13tPhb7zMDx/fiAmGNMeAOFZC7UIQnLtTXfA9SmKiRJKXDXJ9IG+hD+w/a/4
	lLx/pOKY4/jyKyfNu/JnZQY4WlSP1Fmqd1VF0LnOsUDCdSLo93e9OEwk6NndM/+T
	fxi/tXyjXURDCQmrZMzsuePqakFO5S5S3NVlES/hvPOGc5dYGL+1k4O6u0D8rdig
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyen2rku-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 21:03:26 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJYP0B3407997;
	Fri, 18 Dec 2026 21:03:25 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmdxqxpyq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 21:03:25 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BIL3NhE27329078
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 21:03:23 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BEA0C58063;
	Fri, 18 Dec 2026 21:03:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4BFD658052;
	Fri, 18 Dec 2026 21:03:19 +0000 (GMT)
Received: from li-49acbccc-2994-11b2-a85c-d51b89e344f1.ibm.com.com (unknown [9.69.72.205])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 21:03:19 +0000 (GMT)
From: Pavithra <pavrampu@linux.ibm.com>
To: ritesh.list@gmail.com
Cc: akpm@linux-foundation.org, aneesh.kumar@linux.ibm.com, chleroy@kernel.org,
        donettom@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        maddy@linux.ibm.com, mpe@ellerman.id.au, muchun.song@linux.dev,
        npiggin@gmail.com, sshegde@linux.ibm.com, stable@vger.kernel.org,
        Pavithra Prakash <pavrampu@linux.ibm.com>
Subject: Re: [PATCH v2] powerpc/mm/radix: map only the requested vmemmap range with base pages
Date: Sat, 19 Dec 2026 02:33:16 +0530
Message-ID: <20261218210316.427320-1-pavrampu@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5d534d2b735518722e336f2129ba6b0b5412cb6c.1797398758.git.ritesh.list@gmail.com>
References: <5d534d2b735518722e336f2129ba6b0b5412cb6c.1797398758.git.ritesh.list@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4MyBTYWx0ZWRfX/QJGu7/tkB5u
 Tm3eXGFigqM2oITBQy4q2m6Q3IgjpgOGgfeNcMHrP+IJv0ON1nAH3HiRZQ5OwA+p95Np8Ek7ZKF
 Jc3h89MDZlSR0Ka07TLaD6jZqsFqEd0=
X-Proofpoint-GUID: 2iq-p8LJSbLxhcPeCxfAQhqlxFF1eRlf
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b259f9e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=Uv9NjG45AAAA:20 a=VnNF1IyMAAAA:8
 a=sZKUenNezKV_LF7aaa4A:9 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: SEnt3ol_PgJ4PVMhz6X8PXuQaVAWYd3f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4MyBTYWx0ZWRfXyymZM12M2AR6
 OUn3hxN4eA7CyLjucyXXnuGBR5qmpYZEJFssnBr/ZfcwRrZ3cUaCissp/AWOIR2c6S493+HTfAA
 K8mJrT6CTErVg71a1GnEXrHAg9lrAm929y06AapUerrsTuJUl7wdv1I/VwMCJ9Iuxhv511hSGbJ
 5CRNduevL5qMgLRjO1BSq7FOkavSB6rfEdQIvV9dnX9cdhxcciDOjSYfw0AAJ1zjhV+vr6Tv+GV
 QePwfk/dsqDRT8716J+sjXo3ygzY4CXNeKyh7ynOcDSEANOUxtTmgap8KIUfWsttTJeRLs5ie92
 dGOUY2edTW3ynVhpa+XQ7HvTkvxdrhIyff1ljBz6CYFFeXpPwUwpkxUTr2yakTbtyUDg/cMuelj
 otYyQEqdDsKH26f3p8jSLHe2kDuvpAJM0oXMXavMuE0MX1DP/IjbymowqKl2YoxIU8pHSP1CM2P
 EPTp2WU1OCN7W1qfzcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180083
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on Power10, 
WARNING is not observed after applying the patch.
Also ran ndctl regression test suite via avocado [ https://github.com/avocado-framework-tests/avocado-misc-tests/blob/master/memory/ndctl.py ]

No issues observed. Thanks for the patch.

Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>

