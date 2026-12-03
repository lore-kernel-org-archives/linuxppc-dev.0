Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AF7606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f9qEItyV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4X2dNBz2y8m;
	Fri, 04 Dec 2026 00:41:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305292;
	cv=none; b=JdYBsGxyVX+8C8NBJes2QWpAOMePkQMOJBEubJVilCmzfsQ5hn+D0ZGpg0xy1sNFH6F41kDcNJ5aOOQeEk+DbKIATNX2ujQbaNPZHsaLmTkZGtW6jqEh/jFejcpsR1J16Y8R2jba91ScQGLZpRhSRqlIg9GvaUWBncW2NgjbyRqntMM6D43DWEOHc419S1/MKrOZavZvR9ahpFOHsdEgiWkyszoKVFMFMWsma6rgxHjz+viiOrY7GOdH6GgAC+Fc9BZgtJnSor6XCz4wRnHcCUFW623o7xA1KJRfnW25TC1yuTWh2dxLGgA1XftiiSHJpoOnxFfu03Rnt5kQRC9lVg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305292; c=relaxed/relaxed;
	bh=3mOw/nSAfQiZ1BYw1V51eE+Zkq1IJUjBL4DvAzDQr8E=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=nw3cM4nfvHIyx31XQUL+NDLaarFcpgHyMbdfJLnRiN0jL/XeYWS3MKsVYD3iboVcnayxhAnjKHbwU2x19gyVuH26r4OmbcRE9ay+PThMrAyaDRI+mzVQoe5lGpWkiGve7yg58+qI2httNw53PshuB4hyQWC6Dg+XhkbNAFZaHB/Chbhveb2xVA2qvWB14RZY9nEtRLOK/wL3IEBO+nXsjiMTlxhRy2xMxv10Gn5MsX9CjFNja8gR2/OyBWPE4nEh7GPNo/GWANnHqDxQeLS336dqHWk0xymMd8zjm/odLe5biAMzOx0OOvRmHBEg0pRnGc5oHAX4tl1bXeMiHr5M2g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f9qEItyV; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f9qEItyV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4W4z2Rz2y2L
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:41:31 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 396DE176A;
	Thu,  3 Dec 2026 05:41:28 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6CDFF3F7D8;
	Thu,  3 Dec 2026 05:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305291; bh=Zg5CroJ1hTJ74NQKSNoiVmjyuCYXqlICjJ12uwHqakw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=f9qEItyVJAMTk1e12TcxZi1Z7RLvnF237ljSRawbEKdhCpMNkheeeGITzBjhnBMsF
	 ZUc7QUqxGNa3BW5Daq49Eg+Luol22gaXlvUtKXEelO9s1niR/oUqDF4w39q3oTElmY
	 Hs1TtSzUFHzPQkr1/pmIXUeHLGQWTrn6VBcETjYY=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:15 +0000
Subject: [PATCH v8 10/22] ACPI: APEI: GHES: keep task work valid through
 error reporting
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-10-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1621;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=Zg5CroJ1hTJ74NQKSNoiVmjyuCYXqlICjJ12uwHqakw=;
 b=fNmePew8BAOJEttq2N0TchRCtjfqf5pOJ+qGzRCdiHA6BJWRfxZ1pJSeFmAMwnfk33/tAvnfM
 VmVhTYaCJJ/CqX3b6kuc6EmZDCYOCZ/m27s/pGOyVyVuOWtShQOOFQ5
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memory_failure_cb() returns its task-work allocation to
ghes_estatus_pool before handling the result from memory_failure(). When
memory_failure() returns an unhandled error, the diagnostic path reads
twcb->pfn after the allocation has been returned to the pool and may have
been reused.

Keep the task-work allocation valid until result handling and diagnostic
reporting have completed. Return it to the pool through a common cleanup
path after its final use.

Fixes: c1f1fda14137 ("ACPI: APEI: handle synchronous exceptions in task work")
Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708144441.6E1181F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index b48b1f56a429..94f539f5d676 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -521,14 +521,15 @@ static void memory_failure_cb(struct callback_head *twork)
 	int ret;
 
 	ret = memory_failure(twcb->pfn, twcb->flags);
-	gen_pool_free(ghes_estatus_pool, (unsigned long)twcb, sizeof(*twcb));
-
 	if (!ret || ret == -EHWPOISON || ret == -EOPNOTSUPP)
-		return;
+		goto out;
 
 	pr_err("%#llx: Sending SIGBUS to %s:%d due to hardware memory corruption\n",
 			twcb->pfn, current->comm, task_pid_nr(current));
 	force_sig(SIGBUS);
+
+out:
+	gen_pool_free(ghes_estatus_pool, (unsigned long)twcb, sizeof(*twcb));
 }
 
 static bool ghes_do_memory_failure(u64 physical_addr, int flags)

-- 
2.43.0


