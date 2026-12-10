Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EFB606A334
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 05:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JzeysrH3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlMKF60z1z2xnW;
	Thu, 10 Dec 2026 16:51:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796881905;
	cv=none; b=YY30TB6tjtqKeDFX1sPe3XX8te2SxIyuj7JIJGtfpWwyJqWwc3xgzn8tCurbO9I5Za93cSVExcBq1idpCOqbrqu18mGwg8BagI61C9So2BHYCBWtl71ZhOHWQvsVXfnywMRtdqnGZH7zkUkJjSzBbe0QbS7Th9nNzNrIKJSC37K3eGTqSrVZnVUe9Li/6O2mNx7IfWeN8mQ7K7nIVp7x4s0tuQ7NQ0xuLtuGKAX2T9pQaCg/zkdYLLrpQVaT2ko4Ys6Th/07C+W/X8s8L6++G6GwNlvJyfgGqbIOyq4pFf5xoKwfQoCHAKO5o7w81Je0gsTwt/Cvc9gdLIa52f4CSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796881905; c=relaxed/relaxed;
	bh=4oAY4gAycg6ZGLx4u5x+AD24emDLRX6qNgFrkXGWYyM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=e8HjJQ6QRiRpvvQIlnnzQ3oC/H7c7ZSlPLS6dBm8eXVRqxO6YeICUrdx1E0MCulBqErqbg16q63iMV+C0MuRnuyz9G7Fe71iiavUZWS/0xFy73JRbRNTnqVGf2v6BM0NsPe+vXGdGTLDOMXcrK2XJwYUUx/TOCiZh7A4CVSuIPoIzAYE4hUTq9aEAMtPgMb51yMp/D5cjb4UJtYXxkGeD088vDSXp3NFLIhWV5kzzvk9Pdvj+je9ajX9zAbP2Z2D15yUKfh5+oPFGoNMjjBcG6JjwbvNyZOhxsdjItDTlPUn5RicCBq9lIOrYZD1Ic9odYF8QdpRSAovCw+F2NbYYg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JzeysrH3; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JzeysrH3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlMKD5CDpz2xlq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 16:51:44 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LEkW53494915;
	Thu, 10 Dec 2026 05:51:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=4oAY4gAycg6ZGLx4u5x+AD24emDLRX6qNgFrkXGWY
	yM=; b=JzeysrH3pvkGoiYhOQStkZLsKddnVFQL10AyqL/VFYPA1ZXcebxY+bxpy
	4LQ7OhmT851QpV9qy/G3iWCxBLx0835+80LjKfeCt/EBgTYnOhllRGHp3LpIxSxt
	pe7Zp3JqlAortLSpz14pnyBklGrAPQwyW4FDjTnTRcNCrZWjckv78Mq+GQLMmVkg
	B2LI97aq7DmMIeo8eS53AH/RG4hw35lclrIgoiZU/GQxchK/l34LrkBR7DKhLp6n
	fTmiVVq84c79nAD9yIOcH5vRG1or+BHuTR3wJR3HtWGy551aAss9F3/4v3uIsuFn
	qAVtxAJoeRKHAwVwcQjAjAsBEDVfQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qm759-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:32 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA22QDr3523612;
	Thu, 10 Dec 2026 05:51:31 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxurm1e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:31 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA5pU8n30868202
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 05:51:30 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 720D758055;
	Thu, 10 Dec 2026 05:51:30 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7987358067;
	Thu, 10 Dec 2026 05:51:26 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.157.173])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 05:51:26 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/7] powerpc/numa: Enable coregroup support for shared LPARs
Date: Thu, 10 Dec 2026 11:20:39 +0530
Message-ID: <20261210055039.876844-9-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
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
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: IM24OZGKvbx4VjDJm4uQ93ejwv7gq2Zr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfXzhgMq++FGlEQ
 7D5c9YdaGvDnz5AVmjL7AOMU1Ezdnkf77uXQEb7EOyImM037pWuy4g+GgUFDjCMpGFJupC8/Raj
 7d3pzWK56+6K24hB9l0HOAuGj0jfE8an1dhK79h4l4aVmZGp3oLZFC+RlnVJMyNVohQxejrD0JB
 AmQl1eULYngu3g4ZG/+ynlntRYPDwTnzaYr9YAbMFbwESL9i8b4rrWafbv7EWIMIQJwwTjz6SgW
 92CalhZO9jro8CLSOB+cwnMU+7xNQt28c4VnrK+0XIWe1an+2VR0YxKPD7AWwaohLe51TwZTCcg
 Ih4dSxmNfsdRN7gHSZuZjLPReo8OpRtvQ7Y7n6yRw5kwV9mXykualco/56j0j9t5bWDpr+bf/UT
 h1naactQCHu59pPuPVApLThtSy8ieF7GustjDPB2sYhWv4PnoWZtELE+QcLqSnh6lt6Vbx/VDqY
 KMGFxElUpB8Dx5sCw8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX7s/2i8+nJUOX
 wfU9o4jP4G8Et2vyI5WyeuNbWnzj/BkejjjDnrZ3l3r+F/u5SyG24Q++quzKTI/zquRf+iToznN
 PFGh8DWORiDzS9sAsxQGdh6bAc8Jluk=
X-Proofpoint-GUID: qEraWLa-gD9qK_GaHSjr3hfSvPTtncNC
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a3de4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=ifyiEVUEZtj5hR_i-WMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Coregroup topology is currently disabled for shared LPARs even when
coregroup information is available through the associativity hierarchy.

The associativity hierarchy differs between shared and dedicated LPARs.
For dedicated LPARs, a coregroup level is present when the hierarchy
extends beyond primary_domain_index + 1. For shared LPARs, the hierarchy
has one fewer level and coregroup information is available when it
extends beyond primary_domain_index.

The processor sharing mode is not known when NUMA properties are
initially parsed. It is determined later in pSeries_setup_arch().
CPU associativity therefore initially uses the dedicated-LPAR
interpretation. Once shared processor mode is known, reprocess CPU
associativity to detect the coregroup level using the shared-LPAR
hierarchy.

The series also separates coregroup discovery from NUMA enablement.
CPU associativity is processed even with numa=disabled, while NUMA node,
memory and PCI processing remain disabled.

Patches 1-3 prepare the coregroup detection code by removing redundant
coregroup detection, consolidating the VPHN associativity lookup, and
factoring out the coregroup-level check.

Patches 4-6 allow coregroup discovery with NUMA disabled and restructure
CPU associativity processing so that it can be reused after processor
sharing mode is known.

Patch 7 accounts for the shared-LPAR associativity hierarchy and
reprocesses CPU associativity after shared processor mode has been
identified.

Tested on:
  - Dedicated LPAR
  - Shared LPAR
  - numa=disabled
  - CPU hotplug
  - Memory hotplug

On a shared LPAR, /proc/schedstat did not contain an MC domain before
the series:

  domain0 SMT 00000000,00000000,00000055 ...
  domain1 PKG 000000ff,000000ff,000000ff ...
  domain2 NUMA ffffffff,ffffffff,ffffffff ...

After the series, an MC domain is present between SMT and PKG:

  domain0 SMT 00000000,00000000,00000055 ...
  domain1 MC 00000000,00000000,000000ff ...
  domain2 PKG 000000ff,000000ff,000000ff ...
  domain3 NUMA ffffffff,ffffffff,ffffffff ...

Changes in v2:

Thanks to Shrikanth Hegde for reviewing v1 and providing feedback.
Patch 2: Added back error messages on failure.
Patch 3: Add inline keyword to has_coregroup_level()
Patch 4: Remove check for numa_enabled
Patch 5: Rename variable 'cpu' to 'cpu_node' for clarity
Patch 6: Capitalize 'CPUs' in comment for consistency
Patch 7: Updated changelog to provide ibm,associativity and
ibm,associativity-reference-points
Patch 1,3-6: Add Reviewed-by tags from Shrikanth Hegde
[ Shrikanth: I have dropped your reviewed-by for patch 2, since there were
some changes since last version. Feel free to add back ]


Apart from Shrikanth's review comment.
Patch 2: Reduced scope of local variables.
Patch 4: Dont initialize numa distance for !numa_enabled.
Patch 6-7: Add __init annotation for memory optimization.
Patch 7: Correct check for nr_cpu_ids.
Patch 7: Move declaration of tmp to function scope.

Srikar Dronamraju (7):
  powerpc/numa: Remove redundant coregroup enablement
  powerpc/numa: Consolidate VPHN associativity lookup
  powerpc/numa: Factor out coregroup availability check
  powerpc/numa: Allow coregroup detection when NUMA is disabled
  powerpc/numa: Consolidate associativity lookup in parse_numa_properties
  powerpc/numa: Extract CPU associativity processing into separate function
  powerpc/numa: Enable coregroup support for shared LPARs

 arch/powerpc/include/asm/topology.h    |   2 +
 arch/powerpc/kernel/smp.c              |   4 -
 arch/powerpc/mm/numa.c                 | 226 ++++++++++++-------------
 arch/powerpc/platforms/pseries/setup.c |   6 +
 4 files changed, 114 insertions(+), 124 deletions(-)

-- 
2.52.0


