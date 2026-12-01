Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E2C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 21:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvTd1252
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfD5b5ZfTz3fHc;
	Wed, 02 Dec 2026 08:08:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796158577;
	cv=none; b=C8mLTuf8VLTlFZGUZD6IV/nJzMxeWBYf3zOlRVy8yk7SISaY/HT0o1kn5Xx3pd6AqSd11O82Cvg5NXIm9Y7s8tCF4H6QRG2j/ui+r6WZvruXmyWyA5m73oew56w78LAbLvyi4oD8SXslZmVWtEhhmotsn4BVA0Locdg8/esVQjhuK32GwyndWL18ygF5ergQ/easwxQWtgiG88VRqLXYmNRE9h3i++n8JL1oq0wHeVcW8GuWiNALnimJWsHFRRclU3IfiG+/kIEnL4YGzi8ymns4FKpxRLkvwy8Wu1wg2POKmHd0CozmU0hGIJu4PUJXNDP6GTVVV6et+wt3jKtzBg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796158577; c=relaxed/relaxed;
	bh=aIeRpoP8YHzsxUffYlGVll6ii+CJCnp8Da9Lx6LTM6c=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=arBiBxkwtGqRHy6QIomQSzmCN/cV6jcMsRznU4tB46IcoGOjAi6t2MTnCkFT7jlZuEQaIdIbxiDb89VEXRVdaC/uxJxZKpqAUEpKyCoJ35jOgYbRlVRwRpmG2VDv/Qa29c0+p/nHwIISyU0PmQTUDdZKqZOI1iZeq8bsFK62wYcqSKUSyf5j8QKu8+UBLChK/kVyIbfLevf9cKq/55cvRIXtb5ZbqbDlLYCeYS3EVbRHEacbdnRmil6xMGFux/1FFOUx7I9XdZfyrrbJPKR2AZX12eERIDj874UWWLsECHoNSynMb8u0LKsSMUYSH0rfKxSsd25tM9GH80OU4836hw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvTd1252; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=shyckless@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvTd1252;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=shyckless@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com [IPv6:2607:f8b0:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfCq423Btz3fHQ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 07:56:15 +1100 (AEDT)
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so5925783b3a.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 12:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796158573; x=1796763373; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIeRpoP8YHzsxUffYlGVll6ii+CJCnp8Da9Lx6LTM6c=;
        b=yvTd1252yX2Dtqs7tQ+GeQ7o8lDb8/gAlbabyn39+uC9hTRYFq1DzOuJp7Jco1S+MW
         pSpKupRZOArgl/VVD7Ekdc5X4B+rsRFjLElNpc3o0WRmfEnllxTIOoOIQ+eB6+WNY1P2
         KSwWe4P9bnyWgvnWj3VB9xQGjzD3Vbuulm3qekIZfXS9tqV3jU5rwJAblxUqTXUvdvg6
         ccHr/mlUM8AuUhBetWOGfopVoZvTQnuI3jSrsXRi132IzJA8OboQNH1W1pacJmJC9JC/
         hDa9FW6PF5KWHXdZgVAQnDmareL+fes73MeLvxNOo8I8tz23bXdfzP1mIo9WMhuY3g2o
         p6QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158573; x=1796763373;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIeRpoP8YHzsxUffYlGVll6ii+CJCnp8Da9Lx6LTM6c=;
        b=eBSnqPcJ/tkcL1oHFMiv7aneesdI15LkiFkKrb7/XpoGAdExJ+2T8bMLf/V8bXIijA
         Q/ic2Zv9SmeetuFQJtqYP3aloof7LeneQhqIRbMU3JAKyL4vLmeKAc/PZNWlIStiM5my
         vz4tUqKFEf4CRwt9qS/V35hz2uWdqIoQbDgv02n/A27eUZQB4fbX7Gx7L8eWRJc8LvZj
         RMVY84uDnXTJc2HI1mfMeAfac13YTB7NilWNhMLgX8FKg+cZVgcO8q0+Ksgr6LE1L0lA
         KmcQ7SECFvbK2nJpJ0lI39qbo+6Kn/0Xmx9hC5gPx1SFYtsgHhc6OzebXXq7m24cv8z2
         7KLw==
X-Forwarded-Encrypted: i=1; AL+hErGpSgYIUBf/CIsk20TxTDJIMXKTM7rOaDt4HnuiDotOTpca/1nyL/boXGKCNyWDpsfjuCCJ9tjAGl6Ng2c=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8W5vVs+vZG19v8tFCd8SK0AosOCDXLTQ+uEt+CjTUXAqn87bOj
	xrS3TY4hASvzet83YjA8TUGhLA/RwUesxfjXHTy9+Ez3GlHvYFBJ3Nog
X-Gm-Gg: AZFdTZcZhbdatrsMEmbZAlARHTAMmoDCqzAaXuqSRlR6r4ndGOocNeZU3mCwdqtZkeJ
	U8sq6c1QW1D1nHMSoE6iwdFiNzpdWLtVovsGdxH9BCNBiYaFiFa+DQcl9mfegYgICtpmhUaMYzo
	5HaVF0jj7bqMkK2dHkXrCqDVYwHjEIjnwnkeIwjKpRz7L5RK0y/pSEqLYa6IXLYmrtCT0t68wW9
	ATz4LsgZF6/KSuGMZGyCvYvb1RlR+vc+ViuZIGTzC1Q85A2ZFdQNep+rZEHb+0TLSJKBPa1/bQh
	2vej9od2AUiLbonrGPCHUZfBrPTzNo5BzcoIKgMaSntkz2QXBXKaPNp0K6lzmY5dUs53tt/SsZS
	L4LsnbgFUcAUVfjKqq9gOW4deFo3lF/sUvsxzes3SmLsaT+ZxTkL68DH7zOw/amR0Ai5t/zH7Jn
	w5TZFqCP4FvmGargcV+zYEGyTmhFvbk6STyUFl8a3FYKA5mmwCaUE8pPycvoFGBksxFbVG6J0Ua
	Evlc2GIhGb8gZ1QfXu3yFDPl6teisbetVs+Ie1+cGtVfyIv6VlVwAXOoTzCrNtL+hVKj9ootRPW
	IM1NaRxMIwVITAp35bj4VzGKHahC3T1a3r4Y+SXoyR7RIs6ARoUodJJYwsUQrXjH/kCva5d55Bm
	vroJoc9SSCvHNnOs9wRQtYVWJSkpGlgoMBvGlUB/MtzJZIggWv4qd7QH4aKK0Tg==
X-Received: by 2002:a05:6a21:6448:b0:40d:5157:fee9 with SMTP id adf61e73a8af0-40d515808f5mr11227766637.3.1796158572886;
        Tue, 01 Dec 2026 12:56:12 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4c43bsm19984276b3a.26.2026.12.01.12.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:56:12 -0800 (PST)
From: Suyuan Wang <shyckless@gmail.com>
To: alex@shazbot.org,
	tpearson@raptorengineering.com
Cc: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] vfio/spapr: Check the whole IOVA range in VFIO_IOMMU_MAP_DMA
Date: Wed,  2 Dec 2026 04:55:58 +0800
Message-ID: <20261201205558.1318-1-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

VFIO_IOMMU_MAP_DMA checks the request with iommu_tce_put_param_check(),
which only checks one page against the DMA window:

    #define iommu_tce_put_param_check(tbl, ioba, gpa)          \
            (iommu_tce_check_ioba((tbl)->it_page_shift,        \
                            (tbl)->it_offset, (tbl)->it_size,  \
                            (ioba), 1) ||                      \

tce_iommu_ioctl() then maps the whole size:

    ret = iommu_tce_put_param_check(tbl, param.iova, param.vaddr);
    ...
    ret = tce_iommu_build(container, tbl,
                    param.iova >> tbl->it_page_shift,
                    param.vaddr,
                    param.size >> tbl->it_page_shift,
                    direction);

tce_iommu_build() and tce_iommu_build_v2() write one TCE per page,
entry + i for i up to the page count, and nothing below them checks the
index. On PowerNV, iommu_tce_xchg_no_kill() goes through pnv_tce_xchg()
to pnv_tce(), which for a single level table ends with

    return tmp + idx;

where tmp is it_base. So a mapping that starts inside the window and
runs past its end writes TCEs past the end of the table. Each of them
holds the host physical address of one of the caller's pages plus
permission bits. v2 also stores the caller's userspace addresses past
the end of it_userspace, through the same pnv_tce() lookup.

To get there the caller needs an enabled SPAPR TCE container with a
group attached and valid memory behind the whole range (preregistered
for v2), which is what QEMU sets up for device passthrough.

VFIO_IOMMU_UNMAP_DMA already checks the whole range, as
iommu_tce_clear_param_check() takes a page count. Give
iommu_tce_put_param_check() an npages argument too, and pass the number
of pages being mapped. tce_iommu_ioctl() is its only caller.

This relies on commit 0b271f7d7f5e ("powerpc/iommu: Fix the overflow
validation in iommu_tce_check_ioba"), before which
iommu_tce_check_ioba() ignored npages, so stable trees need that commit
too.

Found with a static analysis tool and checked by hand.

Fixes: 5ffd229c0273 ("powerpc/vfio: Implement IOMMU driver for VFIO")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested only (powerpc64le, powernv_defconfig, W=1), I don't
have a PowerNV machine to try passthrough.

Changes in v2:
- Extend iommu_tce_put_param_check() with an npages argument instead
  of adding a second iommu_tce_check_ioba() call (Alex).
- Cc powerpc folks, the macro is in arch/powerpc/include/asm/iommu.h.

v1: https://lore.kernel.org/all/20261113-vfio-spapr-v1-1-e3107da71f5c@gmail.com/
---
 arch/powerpc/include/asm/iommu.h    | 4 ++--
 drivers/vfio/vfio_iommu_spapr_tce.c | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/include/asm/iommu.h b/arch/powerpc/include/asm/iommu.h
index eafdd63cd6c4..33583dfca9e8 100644
--- a/arch/powerpc/include/asm/iommu.h
+++ b/arch/powerpc/include/asm/iommu.h
@@ -306,10 +306,10 @@ extern int iommu_tce_check_gpa(unsigned long page_shift,
 		(iommu_tce_check_ioba((tbl)->it_page_shift,       \
 				(tbl)->it_offset, (tbl)->it_size, \
 				(ioba), (npages)) || (tce_value))
-#define iommu_tce_put_param_check(tbl, ioba, gpa)                 \
+#define iommu_tce_put_param_check(tbl, ioba, gpa, npages)         \
 		(iommu_tce_check_ioba((tbl)->it_page_shift,       \
 				(tbl)->it_offset, (tbl)->it_size, \
-				(ioba), 1) ||                     \
+				(ioba), (npages)) ||              \
 		iommu_tce_check_gpa((tbl)->it_page_shift, (gpa)))
 
 extern void iommu_flush_tce(struct iommu_table *tbl);
diff --git a/drivers/vfio/vfio_iommu_spapr_tce.c b/drivers/vfio/vfio_iommu_spapr_tce.c
index 1c0eec228cc6..f92db3c2f02d 100644
--- a/drivers/vfio/vfio_iommu_spapr_tce.c
+++ b/drivers/vfio/vfio_iommu_spapr_tce.c
@@ -948,7 +948,8 @@ static long tce_iommu_ioctl(void *iommu_data,
 				return -EINVAL;
 		}
 
-		ret = iommu_tce_put_param_check(tbl, param.iova, param.vaddr);
+		ret = iommu_tce_put_param_check(tbl, param.iova, param.vaddr,
+				param.size >> tbl->it_page_shift);
 		if (ret)
 			return ret;
 
-- 
2.55.0.windows.5


