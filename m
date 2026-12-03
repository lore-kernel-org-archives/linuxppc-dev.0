Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3B7606A32D
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eBwi/Z2Q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4V0F9Cz2y7p;
	Fri, 04 Dec 2026 00:41:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305289;
	cv=none; b=PmTsZ9QKVRg4a7ri6HajNuLdTPKQPZtOqbegaTmhXyu+yA7X2K9s4r9zieQqrA/KY2gMvaaYR4GflcWgrIG1929PrSRx5SwoK8x9sXKW0pNydv908y809ulWqmOc3RnwcnFpeqeqNW4xi/QnczxQ+lmP50RZMlrVWFyIRxumJCYrN27uCNGOsS5BPQcRvsI5zwq4QygGBp/6MhDmIzs6gm75cyB8TCQpit7EX/fKm4Xc3Kbd+SPNzhDkTYhlVNdvyzBiWxrQM59GWCUA3LlA6y1hZpRTYz87A9+bTdLNlmxDB7dVPt/5aJd+ejogNXEATgEYuBxusqzcHV0lkitiOA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305289; c=relaxed/relaxed;
	bh=BlN/4gij2X9tAcvOVvX6eWbBBx9fHEeL/t/6Du/LMvU=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=SpnFH/NNAyi0uJpR48agK5fohVOA+davhe4N8Rk8ADM9XL4HUmQrmzHilmw2Fzv/XjA8PWwEYTzi5DY4J5cgs2C9JN3HgVUkFL5AayHQEqMw+c2xqjH1yTCwMg803aKZHNaB+53s48uwv5jXHzpO2p6RNu/nDI5gTiZw/bs2OYq33G3gJryl/M4ho0CAsfjfkmWKfL+yFc9DifuBjJCqgk/yQZSTPH9GsHMYVG5oAUwr1exK/YNd8wHDk5t57GOmzp+lRbIhgkEg5Unw9cAR+812ZbRJA1xb2a379naArq73kiYEaoVPsf6AYeHgZoTHuiIAC7pWnFyhELa4ZlEziA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eBwi/Z2Q; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eBwi/Z2Q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG4S2QV6z2y2L
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:41:28 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6122F176C;
	Thu,  3 Dec 2026 05:40:53 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7FACE3F86F;
	Thu,  3 Dec 2026 05:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305256; bh=ap5nRuRr84Cwwd6zes0V/QO/SwWymeeqixETAOdcabY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eBwi/Z2QVbqA8JG5FqT7oqfQLIiE/vEINJuFNApkyX5q+9KE95+YIkRDr3Ddal+vj
	 D4Rf/DA+eCuknbMrOeylPR5S1ZfwO7tDb1wd36kXTfaBEzxd7R3/F4Zzq5d1UE8MM3
	 699wiw/hyaKsn48Z5Eh71cEuB/hVp+/ctYVhtFGA=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:10 +0000
Subject: [PATCH v8 05/22] ACPI: APEI: GHES: apply read-acknowledge masks
 directly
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-5-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1188;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=ap5nRuRr84Cwwd6zes0V/QO/SwWymeeqixETAOdcabY=;
 b=4WGTjzpfGNvyCU4E+M8RuVYjaW7W1k+F1mfDfTYiwtuQ/FVDmANVER0AhE4fWOd8RL75m/4MD
 yWcKn5WDNzODdks+U2XQWCUryM5NFBCMF1ldBKpiU8TJdwDRf594HV3
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

apei_read() and apei_write() operate on the value described by the Generic
Address Structure and already account for its bit offset. Shifting the
GHESv2 Read Ack Preserve and Write masks by that offset a second time can
modify the wrong bits and fail to acknowledge an error source.

Apply the firmware-provided masks directly to the value returned by
apei_read().

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260617141511.F13231F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index dd3a698990e2..6344bfc15a50 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -260,8 +260,8 @@ static void ghes_ack_error(struct acpi_hest_generic_v2 *gv2)
 	if (rc)
 		return;
 
-	val &= gv2->read_ack_preserve << gv2->read_ack_register.bit_offset;
-	val |= gv2->read_ack_write    << gv2->read_ack_register.bit_offset;
+	val &= gv2->read_ack_preserve;
+	val |= gv2->read_ack_write;
 
 	apei_write(val, &gv2->read_ack_register);
 }

-- 
2.43.0


