Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC310606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJ4UTJC2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpW293y9Fz3c2v;
	Tue, 15 Dec 2026 19:49:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797324577;
	cv=none; b=LOOb9Kiq0gVfEvmNKFM/n+99mp3oIitJBi6Ufvq5kr1+gUPngfcYgG2UTYrYo+lheObFif190kG/cvVHm07c6Jw9QCATybqbhKjM86npr6Iy2/GAbrd6nWZeaTU28mcZ6SOjRA0WN/aZNHhadHPzsyVhw70+qBIrf+8VdHkTzby+BanzWvLNvW1H17hI7ufueMkHJY7efDC7Gsdz9NUMS7/2Gd6As82jUZ/IPk6XIzTgM16m+wdGcMu8Rtpe4gvjAW12SpDqfjIpildca4IGbroYhoWh5Fo4al5VUHdnYSr5bnPQP2nct8DnOw2W61dxanmiJTL7LSBplH0CFLtCLA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797324577; c=relaxed/relaxed;
	bh=WWGZ/9PFM/nn6AK5XPvT4+pP7rzIxu76SWSlPBAHyBE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=jMY9w1JSzGNzafv/ec2/m/1qK/Nqd0JsSwse92jgryYRZ8Mb7vZ4VboY32Oh3PwYLTNYNW/KIMR6Wyhx8T6h3KB8OMBohXV8nDNFk2nG0eV2/de4BN4hyPZELfnWxLHTGTF0eMThkc7TLYMNp9OaSUzQOMlSZldcVqs9pLX3MGm5kl/V2+TATuQBu/kUcs2eyYUzCcg8o8hHQAUn5RXhOTE0DyiKCS7YQ+IJQk1fbsBdLKh2Z4TW3oMovobVGRoR2i2EGmw4v1tG3/yUEn7mfrJrD6ySFCDCgNBNqXnKG2yaFGz0Zmrl83ShD3aJj5azme71Y+LWSBg+8nXe6Gaqlw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJ4UTJC2; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJ4UTJC2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpW284Vtrz3c2h
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 19:49:36 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D4425621B3;
	Tue, 15 Dec 2026 08:49:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A391F00936;
	Tue, 15 Dec 2026 08:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324573;
	bh=WWGZ/9PFM/nn6AK5XPvT4+pP7rzIxu76SWSlPBAHyBE=;
	h=From:To:Cc:Subject:Date;
	b=nJ4UTJC2JPrG0DNy+eisspw/8Lc5wp2Umxh4zwDAskiiiOFetRdFlS22llS3QnUHD
	 0zxadY0c/KcGJv0Oe80gv8DughivVI3FVbVztHV0BUkLyzgB+n7nBN9Kvzfwe+FZyh
	 0EiADn3xZU6UJ0KVA3WvYMN7gtuPS8QRkRBSnegrhRLblhQVtWyPvMcSu7NUv9zPgh
	 IeR5FiaxjETCleoJFfQK4WZp6LTjHiN3/AEpnoTuwLdObaoo22IGdEa341yfKN9Vwc
	 SRE6Itpdsi/QD2DFt7FDf5GnUdSnafmQVui+Tn29hnvjAIrXntgZyxb0zEVrVKPEkT
	 hqN+MhCeSNFhA==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] macintosh/smu: Use shared BCD helpers
Date: Tue, 15 Dec 2026 09:49:01 +0100
Message-ID: <20261215084904.83585-2-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3242; i=blum@kernel.org; h=from:subject; bh=weFlbxAo5X5PXbqiKFrfOXyoCRZ6Ff+6G6mjEYsTay4=; b=kA0DAAoWXqtxINjMdS4ByyZiAGsg/wCixF0A2xu9mgBEHnbBdOLd7+v+zKWap0Q37KZCoA2Qc 4h1BAAWCgAdFiEE4Jr4mE11fHmyNFi5XqtxINjMdS4FAmsg/wAACgkQXqtxINjMdS7DSgD9H7Z3 FdXjoXplk/a692LA/Yup0LMs/7hiHsDbwxuUnQcBAKopYxcWATURUL8mEy73JIedHjKXs5alGqF HnBYsAPwG
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the existing bin2bcd()/bcd2bin() helpers instead of the local
bcd2hex()/hex2bcd() functions and remove the now-unused definitions.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/macintosh/smu.c | 52 ++++++++++++++++-------------------------
 1 file changed, 20 insertions(+), 32 deletions(-)

diff --git a/drivers/macintosh/smu.c b/drivers/macintosh/smu.c
index 54f590d3f22a..05829af74be1 100644
--- a/drivers/macintosh/smu.c
+++ b/drivers/macintosh/smu.c
@@ -18,6 +18,7 @@
  *    the userland interface
  */
 
+#include <linux/bcd.h>
 #include <linux/types.h>
 #include <linux/kernel.h>
 #include <linux/device.h>
@@ -349,32 +350,19 @@ void smu_spinwait_cmd(struct smu_cmd *cmd)
 EXPORT_SYMBOL(smu_spinwait_cmd);
 
 
-/* RTC low level commands */
-static inline int bcd2hex (int n)
-{
-	return (((n & 0xf0) >> 4) * 10) + (n & 0xf);
-}
-
-
-static inline int hex2bcd (int n)
-{
-	return ((n / 10) << 4) + (n % 10);
-}
-
-
 static inline void smu_fill_set_rtc_cmd(struct smu_cmd_buf *cmd_buf,
 					struct rtc_time *time)
 {
 	cmd_buf->cmd = 0x8e;
 	cmd_buf->length = 8;
 	cmd_buf->data[0] = 0x80;
-	cmd_buf->data[1] = hex2bcd(time->tm_sec);
-	cmd_buf->data[2] = hex2bcd(time->tm_min);
-	cmd_buf->data[3] = hex2bcd(time->tm_hour);
+	cmd_buf->data[1] = bin2bcd(time->tm_sec);
+	cmd_buf->data[2] = bin2bcd(time->tm_min);
+	cmd_buf->data[3] = bin2bcd(time->tm_hour);
 	cmd_buf->data[4] = time->tm_wday;
-	cmd_buf->data[5] = hex2bcd(time->tm_mday);
-	cmd_buf->data[6] = hex2bcd(time->tm_mon + 1);
-	cmd_buf->data[7] = hex2bcd(time->tm_year - 100);
+	cmd_buf->data[5] = bin2bcd(time->tm_mday);
+	cmd_buf->data[6] = bin2bcd(time->tm_mon + 1);
+	cmd_buf->data[7] = bin2bcd(time->tm_year - 100);
 }
 
 
@@ -393,13 +381,13 @@ int smu_get_rtc_time(struct rtc_time *time, int spinwait)
 		return rc;
 	smu_spinwait_simple(&cmd);
 
-	time->tm_sec = bcd2hex(cmd.buffer[0]);
-	time->tm_min = bcd2hex(cmd.buffer[1]);
-	time->tm_hour = bcd2hex(cmd.buffer[2]);
-	time->tm_wday = bcd2hex(cmd.buffer[3]);
-	time->tm_mday = bcd2hex(cmd.buffer[4]);
-	time->tm_mon = bcd2hex(cmd.buffer[5]) - 1;
-	time->tm_year = bcd2hex(cmd.buffer[6]) + 100;
+	time->tm_sec = bcd2bin(cmd.buffer[0]);
+	time->tm_min = bcd2bin(cmd.buffer[1]);
+	time->tm_hour = bcd2bin(cmd.buffer[2]);
+	time->tm_wday = bcd2bin(cmd.buffer[3]);
+	time->tm_mday = bcd2bin(cmd.buffer[4]);
+	time->tm_mon = bcd2bin(cmd.buffer[5]) - 1;
+	time->tm_year = bcd2bin(cmd.buffer[6]) + 100;
 
 	return 0;
 }
@@ -415,13 +403,13 @@ int smu_set_rtc_time(struct rtc_time *time, int spinwait)
 
 	rc = smu_queue_simple(&cmd, SMU_CMD_RTC_COMMAND, 8, NULL, NULL,
 			      SMU_CMD_RTC_SET_DATETIME,
-			      hex2bcd(time->tm_sec),
-			      hex2bcd(time->tm_min),
-			      hex2bcd(time->tm_hour),
+			      bin2bcd(time->tm_sec),
+			      bin2bcd(time->tm_min),
+			      bin2bcd(time->tm_hour),
 			      time->tm_wday,
-			      hex2bcd(time->tm_mday),
-			      hex2bcd(time->tm_mon + 1),
-			      hex2bcd(time->tm_year - 100));
+			      bin2bcd(time->tm_mday),
+			      bin2bcd(time->tm_mon + 1),
+			      bin2bcd(time->tm_year - 100));
 	if (rc)
 		return rc;
 	smu_spinwait_simple(&cmd);

