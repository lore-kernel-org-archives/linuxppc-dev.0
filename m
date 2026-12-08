Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FE0606A336
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 17:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ej5u6E8T
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkQnW0XjTz2yRn;
	Wed, 09 Dec 2026 04:24:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796750671;
	cv=none; b=Zn0ZC/ml5JP5jOqLKgDnEraHzg9U28gPTsKgpJuLQvXEp0TRZbEwX1boT+bL0uIYjigyFfH+gAWHccnJKjo+FMMXzSuPs5CjHOPk0It6euo5dqIhat8UitzkyT21JSemuBL/6/eiOwv6TqNIbpOpwsHU6vgSEXMw6y4tSeJd8JkzcVP1dUYXHqiDEF35+r4fDBkqkR6BuWvDNsXI9vejIUwmaiUbKD1st4mXQwyD1LOxl8w+u3aRP9VqqfBrc55SitbtN4Q3M4wKifDzaxVmYe0W9QSSdPzkwKWFo+No5AuL9k2G+DiFjylgp9DgvQoDV30OTlzTtCVq1x1CuXeZ2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796750671; c=relaxed/relaxed;
	bh=Mn1jHUb1Qy21Xpl88DgdcECPkR0sv75Yzr7/L7sh5cU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=CTzMu78tfJoGOXZ3kXnhai5/OAHRGzE+/MO0OhY2aRZkjcspmBGc0dS52oJkDqFUsseuuOPqPERdN2vUcAhMcAYjKnJ0CPQIEglEEQyxhwg/V9BmQPMyg/RprTQAuIiyCPfIqJi2UfgZ31sVbkG40OtGXnMN6LJi8CCiHklkeiIv4IS5FNX4go197MBVTCTRGAQYH7xGct1DQUYO77mSNX+EVpXzcZps8Y77R75CEfmGyJ5dZv8jsJKOpOkmChUZPjtjdXkDg3TBbjZusEaOTd4ePBzzuy82MbXyg+kOfqq421dwB7Sn8Ac5YCoJtjsaksIjOmRaImBi0Y+t8UlwlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ej5u6E8T; dkim-atps=neutral; spf=pass (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=thuth@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ej5u6E8T;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=thuth@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkQnT4hrtz2yRP
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 04:24:27 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796750669;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Mn1jHUb1Qy21Xpl88DgdcECPkR0sv75Yzr7/L7sh5cU=;
	b=ej5u6E8Tr2zG4cwixrujdiBiCU9Ks4QyI/Pubiywhy6dyd2NT8g56dINxksHraIhj84xe6
	lLMQ0Dl6qK4Jgp6IF/j3/CH2iT60FaEorfSQzBhEJhZPlMGgEaEnWvne29rzagP9VpA7iM
	od2hHPCOwsp3UI4GleYjfmkTC+Nw1q0=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-638-9Vx6oniuOtOOdDjUE42Evg-1; Tue,
 8 Dec 2026 17:24:18 +0000
X-MC-Unique: 9Vx6oniuOtOOdDjUE42Evg-1
X-Mimecast-MFC-AGG-ID: 9Vx6oniuOtOOdDjUE42Evg_1796750656
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 884C91920A51;
	Tue,  8 Dec 2026 17:24:15 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9B7B31956054;
	Tue,  8 Dec 2026 17:24:12 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: linux-kselftest@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Shuah Khan <shuah@kernel.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH v2] selftests/powerpc: Fix set-but-not-used errors with GCC v16.2 in ebb.c
Date: Tue,  8 Dec 2026 18:24:11 +0100
Message-ID: <20261208172411.894886-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: akOAdwRYVxhYRaRqaoGrckT-gkViEDQ1JCxJh-6adZk_1796750656
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When compiling the powerpc selftests with GCC v16.2, the compilation
fails with:

 ebb.c: In function ‘ebb_child’:
 ebb.c:352:18: error: variable ‘val’ set but not used [-Werror=unused-but-set-variable=]
   352 |         uint64_t val;
       |                  ^~~
 cc1: all warnings being treated as errors

mfspr() is already an 'asm volatile' so it will be executed even if
the result is not used, thus let's simply remove the variable here.

Suggested-by: Christophe Leroy <chleroy@kernel.org>
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 Split from the earlier patch here with the suggestion from Christophe:
 https://lore.kernel.org/lkml/b2abcfcd-2d89-44a3-ac03-7354c3be2436@kernel.org/

 tools/testing/selftests/powerpc/pmu/ebb/ebb.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/powerpc/pmu/ebb/ebb.c b/tools/testing/selftests/powerpc/pmu/ebb/ebb.c
index 21537d6eb6b7d..764c6b2a97e9f 100644
--- a/tools/testing/selftests/powerpc/pmu/ebb/ebb.c
+++ b/tools/testing/selftests/powerpc/pmu/ebb/ebb.c
@@ -349,7 +349,6 @@ void event_leader_ebb_init(struct event *e)
 int ebb_child(union pipe read_pipe, union pipe write_pipe)
 {
 	struct event event;
-	uint64_t val;
 
 	FAIL_IF(wait_for_parent(read_pipe));
 
@@ -388,9 +387,9 @@ int ebb_child(union pipe read_pipe, union pipe write_pipe)
 		FAIL_IF(core_busy_loop());
 
 		/* To try and hit SIGILL case */
-		val  = mfspr(SPRN_MMCRA);
-		val |= mfspr(SPRN_MMCR2);
-		val |= mfspr(SPRN_MMCR0);
+		mfspr(SPRN_MMCRA);
+		mfspr(SPRN_MMCR2);
+		mfspr(SPRN_MMCR0);
 	}
 
 	ebb_global_disable();
-- 
2.56.1


