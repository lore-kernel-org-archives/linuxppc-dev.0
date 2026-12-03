Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E488A606A690
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oB3JlbWV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG501hRWz2yDc;
	Fri, 04 Dec 2026 00:41:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305316;
	cv=none; b=BgTYJ1pTxfDk9SvcXKtYd6HaUxaK5gEnf/Jf3W1RZ6hYMaDPbXb3948mVKExs7c1G+XY97lH+xx/dLg5EKj1AqH8ocRHrgV7TGEpQeZb3ehcCreTYIf/xNUvJHvMVfuHvGAtL9RdbwlHefg1dHgARduzK/QY+aO/couiqcCFjWZXCxRE24WJ/lauiLAJpc2B63SfrLHlBQ4CE4i7W1M5ppuTeqlPnuJgm5myed2nu1OLwDv12csAXMM+9caksxT/cZ2FfrUUphRnNvou+/Ymj/1f1PL/aknqaAk6a2LXhet8Ch46UASIXueipp4idQNoctNkmcmkvBvZpdPUaw71tg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305316; c=relaxed/relaxed;
	bh=2CtFw1VeA81+7MGjoqMh8ux/NoXinUemNXM1D8qXb1M=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=K40piy4jWrARiKLR3x/cStZKq8WRnXQHvZ7qK7rlsYcE5aS1QBymdJFqIZ2Dm43TtOp0AOyslnwJeHiEX0Fx80fP36Z2C11jUTumZ3rnWnsjuylFpBNwdkUqvU84LlqNwWwi0nR0+QHmrYfdrjc4iVU1+MbQbYBq8SmhseD+pusEr7RpqxbMPG4S1uAmJIrFNQjKJ0CBV7CgzfHpL3sTy96hTdwWavBZ/fJmwNL5EbnZSvIKlZuAW6pJf9zB5/aQgegPpa91XpOsUsSQEWo8f2NZ2VLh+wuV0rSU5XoALLLEFQYP3cb8prTP6V6ybTZw0MVn/l+JOq6pa/cealG0yA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oB3JlbWV; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oB3JlbWV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4z2XfYz2yDD
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:41:55 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3DB19169E;
	Thu,  3 Dec 2026 05:41:21 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 786113F7D8;
	Thu,  3 Dec 2026 05:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305284; bh=2pdPp/iKaGxvvRz5PHPbEcoXv6wNHZAwn6hpHHN31FE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oB3JlbWVUqcaV/SOpyyMZi1FWJKKohnjeoliFYbqAxCCYZ1yhqpSFEJTk1aCEdzGV
	 sMIahrjCnGK7GBPGoJiSHjW1QN7F9+14MFbIdqahZt3HKprGcuMSCEGVXcVnG+sFHS
	 MZvJ5COexrj1S9W7et6dorr0P39PlaaIcQJF0jFc=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:14 +0000
Subject: [PATCH v8 09/22] ACPI: APEI: GHES: allow the error status pool to
 be extended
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-9-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, 
 Hanjun Guo <guohanjun@huawei.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, 
 Saket Dumbre <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, 
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
 Mahesh J Salgaonkar <mahesh@linux.ibm.com>, 
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Ahmed Tiba <ahmed.tiba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
 acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-edac@vger.kernel.org, 
 linux-doc@vger.kernel.org, pawel.chmielewski@intel.com, 
 rdunlap@infradead.org, justin.he@arm.com, David.Hu2@arm.com, 
 Michael.Zhao2@arm.com, icheng@nvidia.com, Dmitry.Lamerov@arm.com, 
 maciej.wieczor-retman@intel.com, sourabhjain@linux.ibm.com, 
 sashiko-bot@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=2559;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=2pdPp/iKaGxvvRz5PHPbEcoXv6wNHZAwn6hpHHN31FE=;
 b=D2swjyGIf7TaOhjUye5YwF1jFvvXE/KWwdOnuPa6dJ4twbaVREU7lQEo8LONwD26phKL9rnvV
 l3SWruXtuoZD/IwmfXRTPvF0qwbWFyFxV3aHG3uwBYhc1jzCDyCNhdx
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ghes_estatus_pool_init() always creates a new pool, overwriting the global
pointer. This is sufficient while GHES is its only caller, but additional
firmware-first providers need to contribute capacity to the same pool.
Concurrent initialization could also replace a pool that is already in use.

Serialize initialization, create the pool only for the first caller, and
add a separately allocated region for every caller. Destroy the pool after
an allocation failure only when it has no existing regions.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260518123939.A9E15C2BCB7%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index b38806d205ab..b48b1f56a429 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -172,6 +172,7 @@ struct ghes_vendor_record_entry {
 };
 
 static struct gen_pool *ghes_estatus_pool;
+static DEFINE_MUTEX(ghes_estatus_pool_lock);
 
 static struct ghes_estatus_cache __rcu *ghes_estatus_caches[GHES_ESTATUS_CACHES_SIZE];
 static atomic_t ghes_estatus_cache_alloced;
@@ -201,30 +202,44 @@ int ghes_estatus_pool_init(unsigned int num_ghes)
 	unsigned long addr, len;
 	int rc;
 
-	ghes_estatus_pool = gen_pool_create(GHES_ESTATUS_POOL_MIN_ALLOC_ORDER, -1);
-	if (!ghes_estatus_pool)
-		return -ENOMEM;
-
 	len = GHES_ESTATUS_CACHE_AVG_SIZE * GHES_ESTATUS_CACHE_ALLOCED_MAX;
 	len += (num_ghes * GHES_ESOURCE_PREALLOC_MAX_SIZE);
 
+	mutex_lock(&ghes_estatus_pool_lock);
+
+	if (!ghes_estatus_pool) {
+		ghes_estatus_pool = gen_pool_create(GHES_ESTATUS_POOL_MIN_ALLOC_ORDER, -1);
+		if (!ghes_estatus_pool) {
+			rc = -ENOMEM;
+			goto out_unlock;
+		}
+	}
+
 	addr = (unsigned long)vmalloc(PAGE_ALIGN(len));
-	if (!addr)
+	if (!addr) {
+		rc = -ENOMEM;
 		goto err_pool_alloc;
+	}
 
 	rc = gen_pool_add(ghes_estatus_pool, addr, PAGE_ALIGN(len), -1);
 	if (rc)
 		goto err_pool_add;
 
+	mutex_unlock(&ghes_estatus_pool_lock);
 	return 0;
 
 err_pool_add:
 	vfree((void *)addr);
 
 err_pool_alloc:
-	gen_pool_destroy(ghes_estatus_pool);
-
-	return -ENOMEM;
+	if (!gen_pool_avail(ghes_estatus_pool) &&
+	    !gen_pool_size(ghes_estatus_pool)) {
+		gen_pool_destroy(ghes_estatus_pool);
+		ghes_estatus_pool = NULL;
+	}
+out_unlock:
+	mutex_unlock(&ghes_estatus_pool_lock);
+	return rc;
 }
 
 /**

-- 
2.43.0


