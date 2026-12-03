Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CA7606A33A
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=A9xIxqW4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4B5lsWz2xNT;
	Fri, 04 Dec 2026 00:41:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305274;
	cv=none; b=C7+pi9OJ4f0QBkRB9b4uLUtNcjuebl+mnmjVzqqD2xZdabWU7GI2JM/3IW+byoTItkkgMe4PrS/gz56F5TKVB35VOCQ17zs1Vxs+P8fiblaT3J4qunNmiQXnUucMILFi2BTeXnQFco9oHnjkkNV4dAK7TzR9Qzc5Zhigyl7g3QJuQ4nxWuYaODCOohT2G/jgmK/1Zn3Fs4gDn8L0XOkll/H+Dz5dzZsvpWoAi3X6DBUkBySYsJZgRxyvEMX5KXGXHwqf6CvlIz1cGDKwCGkZbiuWjDlJUOR7rSapqOrZw8QC6NnfngkFNV8lzHDQsh99Fpoecl3zrMlr25eab84fAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305274; c=relaxed/relaxed;
	bh=fLKNUXz1NcKxJbNaFJkfZ4AUO0ijiMYkq2pNtb28+Kk=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=n+BeJmY9GcRVykv0hGIjiDFD3BESzrOsCUjLCEBEWdunmX5LLpen5SLBH1TvOGrXr1HixD5DWD5WZuvmEMOhX/T3Li9yn4PFvqG4lJ77Kji63e1yFsUvqVC/YX/hcajrMe+tLUN0NeJMxkcVbQaiHJkuW53Q2HR2SP8xLHYJJ9F++y+BwO+LByk1QnwYSS3pyESSr9ajeRyAc7vApptvffSXt4aCw7tpWTfI6SHAC2fjRFn9C49YTDc0Rj+UQSZraShtfwBUsAZAjVIkY/FaUzZR0idjsqYt0pVsdmoPePA8JYx0HO3CpcVF5cIdrYCZa5Hsvwkthd6Yttbrq1F3ag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=A9xIxqW4; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=A9xIxqW4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG492TFwz2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:41:13 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3FA101682;
	Thu,  3 Dec 2026 05:40:39 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 44F243F7D8;
	Thu,  3 Dec 2026 05:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305242; bh=UgWunpiYuLCV29i0/rJkuSbQHrKvU0GHm9+Oh/Johxg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=A9xIxqW4jgmRj2dea+t27gNZBgQV8m7PfRyIm26JU/er9h1kZZ3QbXb6M6pjX4HqB
	 MHCjKH4+XhqT9Z9S1UIpgf9tjWM11TgjLakCqbQjGIOiNG87wjswJk9N4YuAMz69L9
	 HrByRgIyYRxn6hdIZbpokoQzyj5GP9XGqSwpXTa0=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:08 +0000
Subject: [PATCH v8 03/22] ACPI: APEI: GHES: track error status pool
 allocation size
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-3-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=2812;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=UgWunpiYuLCV29i0/rJkuSbQHrKvU0GHm9+Oh/Johxg=;
 b=Gfl3XD88XZiN5izwxEcwj82uHJsfXVWEjgJlxlekdruimuZIZ3pwhmKMwY79VT5uSNBUOhkwK
 2hK+QbgfKscAy3PQXntuzcwk//79axxMuvfh4fLJd2s/6Kkcg+Cd3w6
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ghes_in_nmi_queue_one_entry() allocates a queue node using the error
status length read from the initial header. The subsequent full read
accepts a shorter error status, but ghes_proc_in_irq() recalculates the
size to free from that shorter record. This leaves part of the original
allocation in ghes_estatus_pool permanently allocated.

Store the allocation size in the queue node and use it whenever the node
is returned to the pool.

Fixes: d9f608dc1564 ("ACPI / APEI: Only use queued estatus entry during in_nmi_queue_one_entry()")
Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708141940.75EA51F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 8 +++-----
 include/acpi/ghes.h      | 1 +
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 18dc77491277..03eee0b2500e 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -1348,7 +1348,6 @@ static void ghes_proc_in_irq(struct irq_work *irq_work)
 	struct ghes_estatus_node *estatus_node;
 	struct acpi_hest_generic *generic;
 	struct acpi_hest_generic_status *estatus;
-	u32 len, node_len;
 
 	llnode = llist_del_all(&ghes_estatus_llist);
 	/*
@@ -1361,8 +1360,6 @@ static void ghes_proc_in_irq(struct irq_work *irq_work)
 		estatus_node = llist_entry(llnode, struct ghes_estatus_node,
 					   llnode);
 		estatus = GHES_ESTATUS_FROM_NODE(estatus_node);
-		len = cper_estatus_len(estatus);
-		node_len = GHES_ESTATUS_NODE_LEN(len);
 
 		ghes_do_proc(estatus_node->ghes, estatus);
 
@@ -1372,7 +1369,7 @@ static void ghes_proc_in_irq(struct irq_work *irq_work)
 				ghes_estatus_cache_add(generic, estatus);
 		}
 		gen_pool_free(ghes_estatus_pool, (unsigned long)estatus_node,
-			      node_len);
+			      estatus_node->node_len);
 
 		llnode = next;
 	}
@@ -1431,6 +1428,7 @@ static int ghes_in_nmi_queue_one_entry(struct ghes *ghes,
 	if (!estatus_node)
 		return -ENOMEM;
 
+	estatus_node->node_len = node_len;
 	estatus_node->ghes = ghes;
 	estatus_node->generic = ghes->generic;
 	estatus = GHES_ESTATUS_FROM_NODE(estatus_node);
@@ -1467,7 +1465,7 @@ static int ghes_in_nmi_queue_one_entry(struct ghes *ghes,
 
 no_work:
 	gen_pool_free(ghes_estatus_pool, (unsigned long)estatus_node,
-		      node_len);
+		      estatus_node->node_len);
 
 	return rc;
 }
diff --git a/include/acpi/ghes.h b/include/acpi/ghes.h
index 7acf209061ea..56274dbe3bff 100644
--- a/include/acpi/ghes.h
+++ b/include/acpi/ghes.h
@@ -37,6 +37,7 @@ struct ghes_estatus_node {
 	struct llist_node llnode;
 	struct acpi_hest_generic *generic;
 	struct ghes *ghes;
+	u32 node_len;
 };
 
 struct ghes_estatus_cache {

-- 
2.43.0


