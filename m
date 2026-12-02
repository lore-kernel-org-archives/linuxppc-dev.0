Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66981606A337
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nlpDPyI/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfXMQ0L97z2xQK;
	Wed, 02 Dec 2026 20:21:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796203313;
	cv=none; b=nkqO1YvVcKQstw909tNBfvjJGuMuFsovf7eoNWddtl21mE3o23bztBjDJ40ovqbobgqtwT8z7/7v8868/7N0jFVSvMyP8C17WNE71Zja9HXM+/X6T2GEWNCL6RulU27bvkJTXTQ9QUe3tmaeX3RcjKFELorRAfyQoQ5qZhi0V3aMilv9YeOK92f9mrpteGOMTnJ3My9HSIR+v2KuOWR/7mw9AKCl2HD4GsnHj+MMACf7QCQY3r0Vu7wJLnZgmmkfuzqCHl61pemVA23LizypqsJoIKxXCT3f3/AiFPTV/NCgZAwkc1kgcQOp13OAXokcTtyGurEmcT8jb2nb2EGCKw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796203313; c=relaxed/relaxed;
	bh=HYWiczTxDqaT6YzWt/I8EuBMyvo7cLOMyt47qZHfG+c=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=lr1pwAdBdeH2FX30Z826rXqqw29eOcuMAn726TuKliXIO4P3lfcsDE1URQd5OB6+kvLFQ+6SvCidaNS6HfdCXyaDdWsxEoFVxHQxb/EnXPJGFTpq3vHl3XN/kMdjsHbrj6pR+YI14Qhlpms/TTNfjV5KBqoROUOHy8+SJ0pXPFUrf2IYnsK+pYulwMZs+/brEvK321D5eKE6WHgPoTuxe60drxRrh7cQhY/lTTkoVXXEz4cAmII852CjrkYyT07WQQ+UkAfTBAHJI+EianbkD4eJ7uUPhE4fVrH0u2Vy+XwO5i5p9bu2eDdIWKX7bfDe+1WGMsKY2yQTm9ruIUGuRA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nlpDPyI/; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nlpDPyI/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfXMN6v4jz2xPb
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 20:21:52 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274fKw2760234;
	Wed, 2 Dec 2026 09:21:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=HYWiczTxDqaT6YzWt/I8EuBMyvo7cLOMyt47qZHfG
	+c=; b=nlpDPyI/Oi2m93DXAFH9Sq92rpGnySsULIyAwLsiUjDIlcGDEBohqBsJA
	eVJDI2WidjlCAxKhlufrCkolR5UuyCNywJa0HSarYJfLqwn/DLkAKN7M18f6Ghfy
	ycIzxsjOF1Tup2GORbX1iCtv6BLesoSyKGoq38fnH1NO5cW1EKKd2UHV3Jq3kvp+
	3++bTPeK05yZUQe46iNhOSkZ890C7YW8qAhuTgy5jSCmxBgNqu6qnOsVUF3/CimF
	HxAYrJWM11F8okVYLuGORQUEsOSzz57ghkuE9iCFn1GGEF31Z7YcBFIYGTWr9Xoc
	GbYNHeVZUFJEYBmm0AUICYeSevUmg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchrv53-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:21:20 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nFxc4173543;
	Wed, 2 Dec 2026 09:21:20 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fvjyh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:21:19 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B29LFXD49545662
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 09:21:16 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CCD1A2004E;
	Wed,  2 Dec 2026 09:21:15 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4342420040;
	Wed,  2 Dec 2026 09:21:12 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.211.94])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 09:21:12 +0000 (GMT)
From: Athira Rajeev <atrajeev@linux.ibm.com>
To: acme@kernel.org, jolsa@kernel.org, adrian.hunter@intel.com,
        james.clark@linaro.org, tmricht@linux.ibm.com, maddy@linux.ibm.com,
        irogers@google.com, namhyung@kernel.org
Cc: linux-perf-users@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        atrajeev@linux.ibm.com, hbathini@linux.vnet.ibm.com,
        tejas05@linux.ibm.com, tshah@linux.ibm.com
Subject: [PATCH] perf bench breakpoint: Isolate watched variable to prevent SIGTRAP in active_thread
Date: Wed,  2 Dec 2026 14:50:48 +0530
Message-Id: <20261202092048.62028-1-atrajeev@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX63kcRFCcsTEJ
 v/aeONMB9mU5TcXdx8sQLUBadGSMhRV99+2AXvA7GI8YOzWpZbA8ToenJ1se0JDACiOwSQxKtmR
 q4GZ8Z80tMGe13bSV/P/cg4Vlif0iyzjmXcKumjYnEf2WzdAq1CSbpRLBISOISJ8nvvOdo13VQ3
 fogWMiQpDoPPSZFnyj4mY+xVSg+hfO3JZ3WJWIV8ITpJkds8osFbd8alragsBbc5JpyNVIwkNdG
 IyV1TI7jDVBKQMLexe/EEgyKQY3+MnhZrlHdPT8zq7hykP50rt0dhgZ/cofyvgj4pleJl+QBJ95
 TdpPJaNma264pw2Fo6rG+XhFpEWJ0IMXMdHojGrOUuMLwubZv2lQApXWq/hOjttZYOQP3ceDhHq
 eoepOTwYUO6TZ23VVFiiAIKxHxEaFYCzCWNwxKQNSNIXEw352MACUhoNvMELcuPWPPruFNfTP5U
 imAMPjtknPJto3OoQyg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0fe310 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=XWTwOpGJ2QZyoYmwp_MA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-ORIG-GUID: VM-Ev4T-cWLHec6fQP40uXKUXM6Pn-W1
X-Proofpoint-GUID: bBHDAojeoeSyZ5UTnYbAl8SnT16l1RNH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX3Qs47ce/mYlS
 8vKfc8bZVfTrVewjUQHlKa2b4iM301wPQaa1WDKw3XhyLwhebyaDFqGvMpJnfMUrUmk/8ELBWvN
 D5xGbQFvFtQL5I+u86ZyctVq9Hzuv2c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020036
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While running the new 'perf bench tests' suite introduced in the series
"perf tests: Add coverage for the untested perf subcommands", a SIGTRAP
core dump was observed on powerpc (ppc64le) when running:

    # ./perf bench breakpoint enable -p 1 -a 1
    # Running 'breakpoint/enable' benchmark:
    Trace/breakpoint trap (core dumped)

In bench_breakpoint_enable(), 'done' (flag passed to active_thread)
and 'watched' (the target of the hardware read/write watchpoint) are both
allocated as adjacent local stack variables:

	&watched = stack_base + 3   (1 byte)
	&done    = stack_base + 4   (4 bytes)

On powerpc, hardware watchpoint match ranges are always 8-byte doubleword
aligned (HW_BREAKPOINT_SIZE = 8). As a result, 'watched' and 'done' fall
within the exact same 8-byte aligned doubleword window
[stack_base ... stack_base + 7].

When active_thread actively spins loading 'done', every atomic load
instruction hits the hardware watchpoint set on 'watched', triggering
an unhandled SIGTRAP and terminating the benchmark.

Fix this by dynamically allocating 'watched' on the heap so it does
not share an aligned doubleword with stack variables.

Fixes: 68a6772f11dbb ("perf bench: Add breakpoint benchmarks")
Signed-off-by: Athira Rajeev <atrajeev@linux.ibm.com>
---
 tools/perf/bench/breakpoint.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/tools/perf/bench/breakpoint.c b/tools/perf/bench/breakpoint.c
index 1b7cd4481bd2..1f52775621b0 100644
--- a/tools/perf/bench/breakpoint.c
+++ b/tools/perf/bench/breakpoint.c
@@ -198,7 +198,7 @@ static const char * const enable_usage[] = {
 int bench_breakpoint_enable(int argc, const char **argv)
 {
 	unsigned int i, nthreads, result_usec, done = 0;
-	char watched;
+	char *watched;
 	int fd;
 	pthread_t *threads;
 	struct timeval start, stop, diff;
@@ -207,9 +207,14 @@ int bench_breakpoint_enable(int argc, const char **argv)
 		usage_with_options(enable_usage, enable_options);
 		exit(EXIT_FAILURE);
 	}
-	fd = breakpoint_setup(&watched);
+	watched = malloc(sizeof(*watched));
+	if (!watched)
+		exit((perror("malloc"), EXIT_FAILURE));
+
+	fd = breakpoint_setup(watched);
 
 	if (fd < 0) {
+		free(watched);
 		if (fd == -ENODEV) {
 			printf("Skipping perf bench breakpoint enable: No hardware support\n");
 			return 0;
@@ -242,6 +247,7 @@ int bench_breakpoint_enable(int argc, const char **argv)
 		pthread_join(threads[i], NULL);
 	free(threads);
 	close(fd);
+	free(watched);
 	switch (bench_format) {
 	case BENCH_FORMAT_DEFAULT:
 		printf("# Enabled/disabled breakpoint %d time with %d passive and %d active threads\n",
-- 
2.52.0


