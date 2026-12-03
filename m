Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4066606A68A
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jofXphnw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4k3yfpz2y96;
	Fri, 04 Dec 2026 00:41:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305302;
	cv=none; b=YflLoVJtTtoOXVAoOPRywdRrYIbuj+COA5CarRWKol6PsvIlm0k8dQjJQklZHXhuw9O/EST1RVQukeDUZuxgEbtx7DZZJU03PEMdz6iMgiTSDTTFrWH89Rom/EYbpGcb2TW/H0b5JjnxppOBdkKApdcOPPwsaRzX6LZ6XpS1EWaiVsuZUX2SFZNLqqlnPkvWHT5bhpkm8PRKmQ/achuCCHd/Uvgwfjjly+a9WfPsVh2TqLJROr1Cbmge/yjOfZsGyqFuE/qZfBtL/UNt+35bJnIWuaWLVHMsGdnq/CyfivJbt3UUl3k0pE/5FJkB2+T/Dr3A12O/R7u1o92OAmM6Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305302; c=relaxed/relaxed;
	bh=Z2SpmBWLPFryTEsh3C4KYWnS9hLW6KI7mx9Am1yE86M=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=Y2FDisoCkCpE+eZRrnX57UXKzen4GkcjUd/LvcvwuLl0Mn3fdWsISxWbAUr4SiwQwrJy5FCzXfETbCUtouBpChFgGR3BwdaKlROZCJ5wbDi5JYPv9HcI/1dfVJBNudHOZDEJTQ/VjeYk0XehlHr9qQZSSf5rhpC9MZinnfxEcPuhxCNqlyjw/dxqwYItbC/JLXU3T0oKwJNFM/FEMTi6PGvqp1bcgXZNCd/MA23M9R7ScJpQSfkr0nJRK9kj485QGF36VmCXMjwxXPH3mf+pjRsWCyZqZlDqOYKOvxapRvM3Y7G6qHjaNJmyQzu2rFVWIrfVM0br+DZn6GVvHBLBSA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jofXphnw; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jofXphnw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4j4Hygz2y2L
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:41:41 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 49BE5152B;
	Thu,  3 Dec 2026 05:41:07 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 846ED3F7D8;
	Thu,  3 Dec 2026 05:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305270; bh=nPqxEA4YyBTdfkTZ9YzN8B+TH9lIpks1JaQVE/HLm04=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jofXphnw5NRJp/aqnYOilIkvDr4DDTe7vLUt1Nq1+eSW07g2mO/pegSnBTWIho1YK
	 tY1dnpxpr2m7pmzFFduqDeZmLJKiIU27qeiz7NUNqHP7WSYQ/VtezNO0GuS1Rf6jGW
	 PzxIdLEd5uFICgCOJfpwwkT70gFMo+nbTIhzorD8=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:12 +0000
Subject: [PATCH v8 07/22] ACPI: APEI: GHES: free an estatus cache entry
 when no slot is found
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-7-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1148;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=nPqxEA4YyBTdfkTZ9YzN8B+TH9lIpks1JaQVE/HLm04=;
 b=kMovu2eQ2C4RJD5nXm62zb1euKaKn5RNlV0GE6DPdPsjt1C4iIEk5uaRld1QoG2nllJprIdl+
 YIAZRS/MBdkAib4xHEh+yGvRpD2dsy3xlzSWqQjKoYH2H0t7nYjzIN9
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ghes_estatus_cache_add() allocates a new cache entry before looking for a
slot. If every populated slot has a zero average period, the selection loop
can leave slot at -1. The unpublished entry and its allocation counter are
then leaked.

Return the entry to ghes_estatus_pool and balance the allocation counter
when no slot is selected.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260617141000.8392A1F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index d4ddf3c79216..b38806d205ab 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -1233,6 +1233,10 @@ ghes_estatus_cache_add(struct acpi_hest_generic *generic,
 		if (victim)
 			call_rcu(&unrcu_pointer(victim)->rcu,
 				 ghes_estatus_cache_rcu_free);
+	} else {
+		gen_pool_free(ghes_estatus_pool, (unsigned long)new_cache,
+			      GHES_ESTATUS_CACHE_LEN(new_cache->estatus_len));
+		atomic_dec(&ghes_estatus_cache_alloced);
 	}
 }
 

-- 
2.43.0


