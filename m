Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01804606A33D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1VR7lJv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrq01pVyz3c6n;
	Tue, 22 Dec 2026 21:25:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935100;
	cv=none; b=QYvBmX62mQUT7aOIpF6sxeDyL6werWuUnEHZ4RMYeMAWVj1oqjfh092kipbBRDe06+MV2futDjT2SwbafwnDgN+iwHOfW8y6HKPaLlWbD2GTmyfx66lDM/PtXZxmWkH0aWNZkvTx00k+h5cr4d78SjMxNT3/0EFTngiiwFGK+d9Ez4yhUaNSUWJ+5XZuOWM5GgWgu37VurhV4Kx7mRbSnNkNhbkRXVZJ5upiataegx61rEe1rfYRtAFWwahOhw12fpDqUY5Yd0I4bN5GZs6ILSPgKTzCT3JeGOGgO5/Dsmd8gOnFD35YGDBNgPWVWmW9BYNRL+NUntyyHTHqMkNS6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935100; c=relaxed/relaxed;
	bh=o0vYbZmW57KfW/rRBiIswJABXyzv1Uf5wG6ZBPooRmc=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=cjSvyXik9+lnvz+2Ji1OF2z56EL8EMwxriTuSLR/w6ADDzZ7mp5+CF/c/C2lOBCwOo5Eb8SFkeVDmZcZ3S40YyUoKv36YAR0RTbF5j7Im6KxpMf3/3kbTnmLPfz/2qCuTNNx9qVPfogBXSipwg3+RgHg6alumdRqhauPAzMKyR23v6anltrzLsiRZ8ktK0DPy0O97W+im9t85Dntj7rVGNdD57YgCQpoPpvLwFbsBWef7Dzx75aZNPd35y6/H/ynv9fcITo35R22FWBs66mXyg+uBmvRFcdsjpQlnNYXBsgDLSnKNAeU5xnFz9a/rqZ4X0DfxbuJfJ7RpKwKdKwQfQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1VR7lJv; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1VR7lJv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com [IPv6:2607:f8b0:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrpz4lTbz2yk0
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:24:59 +1100 (AEDT)
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8f22973cad1so347564b3a.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935097; x=1798539897; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0vYbZmW57KfW/rRBiIswJABXyzv1Uf5wG6ZBPooRmc=;
        b=i1VR7lJvwcEE72erMJFOVOgDXZ9WEhrlZyyQuCETO0Tbf16MJp3RPQwjo2YPbN7itu
         G6t/+5kdoOkYUvZqXAxEG7hg7N3juDDIoFWNyZtEDD/T2sdKuaKe3tZwKWbvSW91YdaY
         ALolSBbwhztgW335bbDDn5LBIfrcSFs1w8RWw4XAWJNsTdNdwCTxq8itJIOzt5KJWK3X
         ZsrnZwFez+OIjR6hi7z+eA3hczzMaFBpyKcZCJWIYTxyvImNQFbGZn5UkPN+aGdCjlGT
         VjCeM8wNE5Cc6e6sr3wXrLhHfUAgsg/lUyLZrhLvet819rfMuGAepdDYyQgN2HYl/okm
         kH5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935097; x=1798539897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o0vYbZmW57KfW/rRBiIswJABXyzv1Uf5wG6ZBPooRmc=;
        b=X+kJDlhH9/HkXG9zy7CQ20+q/dzpFo3dgmJS3xVcnW1Jvnz8DZgA3BhgJDctwUoj3T
         Zg9WGmBoLhEc8sIC5JVAlmUQp5UTNoIrNSO2NJgz1QfU5HRkJQA5YGpaYnFnD0G5ZvdX
         qWf0sDxSfM/bDG2GX3JICd4RJrKO1jEtiLeEUugo10JVlvVWLsJZXXap36gErt6u1Erl
         sXMjNhCkRCqx3qA29PSBgbxCqTSz3Ak0rFNMN6Em3r8C/yakxbbfRe7pDLXKC4zNOZaF
         xMaEoGhGSvS2D3DrDhnCU1VE7RSeSW/oIGMYW8aL8gJDB0eYOqUT6igNZ/IDKapQS823
         /OMQ==
X-Gm-Message-State: AB4q+uHFuDbkdEsyi+HTidFtI9f2tKPr/952DtwrDuHIWX4eoyvGnPPa
	aAeGPmcDJOle203cdMzu6JRn/GNRzjUbJMOEdjvH0bPYfEwtS9vtWin6QLmauw==
X-Gm-Gg: AZFdTZfQJD7SvbrI79FzcXqxgT5W2OmUm3ABg/QnGRSYUhT0rPAiX21rAKFdH/28cex
	kdnY1ZZI1ChmVBCNsEm84lf1GsyRDQiIFrD9mjjwHY8kAMKnfAQbF5VBhzbMl96Jgv3YGKi4+3f
	EM2SokJQkqXhZfXyJ5b8sp6TEoPNXIztDPffW9TilaTDvr7QHyDuOOPhi6ovrSEfLZI3LLC6t+h
	uQUhe6+4Fup2kbUruH9gdzXXnUL30vxn5f3n1yzv8NjrRjKUGRoO/Hu/TY9X5P0CTBCw96kq0NW
	t22Z9HxePwvRG/vLO4+5uHPiTBOiT0y5DKHq0st+A28Lv4/c9HKmNDrcL9fkyKVSb0rcwrB6nbF
	eXOqeJY8gT0+CcC0a8xj3JhWgFFiE9greGYQGq4COpwULjJeOw5hdFbjmEQSi+7qq+cM2qONKXY
	H7spywPElFQU4ghY/QjJDFbJfh/7U6d6t2bMfsvSI8X2MgybP9DyziQ159WOP8W1RieDPVgh0km
	jxhUtx49WAolJwYEyHg4+Pi61s+9BOHt0WNguFt2ZseYus3s9hr4AL+gZ2hbPZPYyVooNzkH5XL
	bcmymS80ltINlmIPsfDNiEVsy3tWtKcUbli81X7fu506Ey3Op/7KoRc=
X-Received: by 2002:a17:90b:1a8f:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3bbbb8e2a16mr1481005a91.56.1797935097265;
        Tue, 22 Dec 2026 02:24:57 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:56 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 04/15] powernv/memtrace: Annotate memtrace_mutex for Clang context analysis
Date: Tue, 22 Dec 2026 15:53:51 +0530
Message-Id: <503e189ba751b42473724393b4a0bbb1ce1eee19.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds Clang context analysis annotations for the lock used in the
memtrace driver i.e.:

- memtrace_mutex: This protects memtrace_size, memtrace_array and
  memtrace_array_nr.

memtrace_enable_get() reads memtrace_size without the mutex. Mark
that read with data_race(READ_ONCE()), because the value is only
reported to the user.

No functional change.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/powernv/memtrace.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index c77ff3c6369c..db2e433bbabe 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -12,6 +12,7 @@
 #include <linux/memblock.h>
 #include <linux/init.h>
 #include <linux/moduleparam.h>
+#include <linux/mutex.h>
 #include <linux/fs.h>
 #include <linux/debugfs.h>
 #include <linux/slab.h>
@@ -31,11 +32,11 @@ struct memtrace_entry {
 	char name[16];
 };
 
+/* Serialises writes to "enable" and protects the state below */
 static DEFINE_MUTEX(memtrace_mutex);
-static u64 memtrace_size;
-
-static struct memtrace_entry *memtrace_array;
-static unsigned int memtrace_array_nr;
+static u64 memtrace_size __guarded_by(&memtrace_mutex);
+static struct memtrace_entry *memtrace_array __guarded_by(&memtrace_mutex);
+static unsigned int memtrace_array_nr __guarded_by(&memtrace_mutex);
 
 /* Open trace files (> 0), or -1 while "enable" is reconfiguring */
 static atomic_t memtrace_users;
@@ -147,6 +148,7 @@ static u64 memtrace_alloc_node(u32 nid, u64 size)
 }
 
 static int memtrace_init_regions_runtime(u64 size)
+	__must_hold(&memtrace_mutex)
 {
 	u32 nid;
 	u64 m;
@@ -189,6 +191,7 @@ static int memtrace_init_regions_runtime(u64 size)
 static struct dentry *memtrace_debugfs_dir;
 
 static int memtrace_init_debugfs(void)
+	__must_hold(&memtrace_mutex)
 {
 	int ret = 0;
 	int i;
@@ -242,6 +245,7 @@ static int memtrace_free(int nid, u64 start, u64 size)
  * them back to the kernel.
  */
 static int memtrace_free_regions(void)
+	__must_hold(&memtrace_mutex)
 {
 	int i, ret = 0;
 	struct memtrace_entry *ent;
@@ -335,7 +339,8 @@ static int memtrace_enable_set(void *data, u64 val)
 
 static int memtrace_enable_get(void *data, u64 *val)
 {
-	*val = memtrace_size;
+	/* Lockless on purpose, the value is only reported to the user */
+	*val = data_race(READ_ONCE(memtrace_size));
 	return 0;
 }
 
-- 
2.39.5


