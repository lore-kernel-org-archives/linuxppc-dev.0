Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50496606A33C
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 01:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=I53Z/2H9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh9dy0NK9z30WT;
	Sat, 05 Dec 2026 12:25:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796433910;
	cv=none; b=HtPYnW/MekP4TaSHwSfBWXyVYaNd6bDQx4izGryGfgHRjg8iq3J27ZHnV3LdLEuFij3npRVmWznyECF3pCtaGhq1WlTRvWTsgwX9085QhwTGJ3E38PslzmjG4+pl72ofx5Iu2m71jtEr5kFrJkmrWE+XWCPPD0Gx8dprShTADVgXCu6dPM7w7r5i14tLXq31sCMyCeZPYHsBBl6z5xzzDqZut0QL1xIfh62VAJHLHeOwRSug7qqm/8r1AMkSfUBNV7Wgy7WEFUANvX2SDuX5PM5JxXurfCMs4nHRRfZh01NXc8EirwwgyV3QCy7RLiCFPu2G5410CS/TSL8s1H++UA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796433910; c=relaxed/relaxed;
	bh=iOokoGKHnb8yIeIJYdAznffFY9uZeenco4bTdXyTGg8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TK8ajbZ8D4MVpo2/oosTERCXFSV6rJL60mNcpnbwUKxOaC8Psc8thHngC7INqW5gkBFt62f7bCg86F/CqwbH2w8+jDJPJQgvFRvBb+wEjsJmlQm6RIx8bF7klK16THXE9ojxbfh9Ysn8d/zdknhG1k6NMyKGAxxiUnMSASJIvzQ7ZgkUoFlgRTiFnsiPjSq/tyE2B2gL07+amrPk+us6BbBeWep8Z4XPNSuOsA3ScBAyQn3eBFkqLeTR057Nc/Pw9e8IaxpOPpWskucgylyCCg60JoP8Z3ygiCIAbgSTPPV065EAyX1oS6MsQBty2HS9aAML8vTfVyDPseYwXqTdeg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=I53Z/2H9; dkim-atps=neutral; spf=pass (client-ip=115.124.30.113; helo=out30-113.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=I53Z/2H9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.113; helo=out30-113.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh9dv6h45z2yqN
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 12:25:07 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433903; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=iOokoGKHnb8yIeIJYdAznffFY9uZeenco4bTdXyTGg8=;
	b=I53Z/2H9Kge6l3xS8UbKrC3S2MXJBqCFHtIl3xjk/g/k4UR7Qzz6j+GRfdg8mMisQQcpxnq3pC4ZceF9yQpwGuTEFHbPI1MZhlmusNc4owIsi5/MALW+k+kNZrmZIyiGFMMG0vfZstxe+MrvcNWpWPjfKxFKCjTTsusjfEUX8Hc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=75;SR=0;TI=SMTPD_---0XGISF14_1796433893;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGISF14_1796433893 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:24:58 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	akpm@linux-foundation.org,
	rafael@kernel.org
Cc: mark.rutland@arm.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	nikumbh.adi@gmail.com,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	lenb@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	tianruidong@linux.alibaba.com,
	tongweilin@linux.alibaba.com,
	baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	ljs@kernel.org,
	surenb@google.com,
	shivankg@amd.com,
	wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com,
	ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	ziy@nvidia.com,
	tujinjiang@huawei.com,
	mgorman@techsingularity.net,
	kaitao.cheng@linux.dev,
	chengkaitao@kylinos.cn,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	kees@kernel.org,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	glider@google.com,
	ryabinin.a.a@gmail.com,
	vincenzo.frascino@arm.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-acpi@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linuxppc-dev@lists.ozlabs.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v16 1/9] uaccess: add generic fallback version of copy_mc_to_user()
Date: Sat,  5 Dec 2026 09:24:26 +0800
Message-ID: <20261205012435.1406255-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tong Tiangen <tongtiangen@huawei.com>

x86/powerpc has it's implementation of copy_mc_to_user(), we add generic
fallback in include/linux/uaccess.h prepare for other architechures to
enable CONFIG_ARCH_HAS_COPY_MC.

Signed-off-by: Tong Tiangen <tongtiangen@huawei.com>
Acked-by: Michael Ellerman <mpe@ellerman.id.au>
Reviewed-by: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Reviewed-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Reviewed-by: Shuai Xue <xueshuai@linux.alibaba.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 arch/powerpc/include/asm/uaccess.h | 1 +
 arch/x86/include/asm/uaccess.h     | 1 +
 include/linux/uaccess.h            | 8 ++++++++
 3 files changed, 10 insertions(+)

diff --git a/arch/powerpc/include/asm/uaccess.h b/arch/powerpc/include/asm/uaccess.h
index 49039074b33f..be6430a230c1 100644
--- a/arch/powerpc/include/asm/uaccess.h
+++ b/arch/powerpc/include/asm/uaccess.h
@@ -458,6 +458,7 @@ copy_mc_to_user(void __user *to, const void *from, unsigned long n)
 
 	return n;
 }
+#define copy_mc_to_user copy_mc_to_user
 #endif
 
 extern size_t copy_from_user_flushcache(void *dst, const void __user *src, size_t size);
diff --git a/arch/x86/include/asm/uaccess.h b/arch/x86/include/asm/uaccess.h
index f4700ad6b5ec..7a69d407eb3c 100644
--- a/arch/x86/include/asm/uaccess.h
+++ b/arch/x86/include/asm/uaccess.h
@@ -442,6 +442,7 @@ copy_mc_to_kernel(void *to, const void *from, unsigned len);
 
 unsigned long __must_check
 copy_mc_to_user(void __user *to, const void *from, unsigned len);
+#define copy_mc_to_user copy_mc_to_user
 #endif
 
 /*
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..689604cb590c 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -243,6 +243,14 @@ copy_mc_to_kernel(void *dst, const void *src, size_t cnt)
 }
 #endif
 
+#ifndef copy_mc_to_user
+static inline unsigned long __must_check
+copy_mc_to_user(void __user *dst, const void *src, unsigned long cnt)
+{
+	return copy_to_user(dst, src, cnt);
+}
+#endif
+
 static __always_inline void pagefault_disabled_inc(void)
 {
 	current->pagefault_disabled++;
-- 
2.47.3


