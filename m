Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF73606A330
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 15:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oE/kRysd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhXPD1kJZz2yDs;
	Sun, 06 Dec 2026 02:30:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::122a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796459438;
	cv=none; b=Tcx5KaZiZDnVpff6oD9yQWS9O/RXdzNsFE684qvyVGoTBGcTZimDCfGxhAdvQgImNgvJs2Tig0ugLVbMibUSSIYfd5K4TpLT6U+ejcRzE2n/K0eQP3PmdiYfJHZjXjusf3dZk66sKPC1s/OUnH/0IpfZ0oufnTsvEQzFQjkEHMMl3B0hJEfzwHmMvsb/tK74cMm4cyDmVX6rgLeAmBR7jnQJT6RRhpntQMrWythONrMFr9oQV4PWoFJ61rBa1blMDzewiY/ojuVs95D2gK5nNkBGsI9s7dp5Uo0XHLJ2kaZ/PZRImmE/K0Jpt+gaYLxYPYMuLAXimg/R2oWhFW0yqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796459438; c=relaxed/relaxed;
	bh=Iuq/KruD7Zp3BVxpimI+IV04UMzPyLoZBjAv0v6NE3Q=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=OQumZgOaPZWflJSgOtYcUQWBrz/9aGHPr9peABIYFINazMUYC5oogLr6WX8L555bjkBi3pME4ojWDlgP2pTQAw92/pHuWKN/pTaBsQxj86v0gLwNcoPjhtICwgTsV0JTkw/YwfLthfC4bb6zkylz2ondgH0ldg0tDpb11UO5z/lhDTb95FT/Km6/X0QS9ruEcXXLceXVLPaeqV9M8pjlZlfNfjZzVsfPggR27mN75qKjDhgtAqUq6EPC/IHWOr+2hGIUpTlJSt2C8cOruYfKMlJiuI7kwLgzviFGroNx1avAb7oxb3pqIL1xukOPbP35mhu4Q36ZCo+q1W/wqMJ5vw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oE/kRysd; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::122a; helo=mail-dl1-x122a.google.com; envelope-from=praneethb2002@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oE/kRysd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::122a; helo=mail-dl1-x122a.google.com; envelope-from=praneethb2002@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x122a.google.com (mail-dl1-x122a.google.com [IPv6:2607:f8b0:4864:20::122a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhM4s3bnhz2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 19:30:36 +1100 (AEDT)
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1a3c08d6928so2587741c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 00:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796459434; x=1797064234; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iuq/KruD7Zp3BVxpimI+IV04UMzPyLoZBjAv0v6NE3Q=;
        b=oE/kRysdjC/lQ/conQFRaBR9wnPEKxaLRuIuSK3dMQZ9rBrP+I3XCG9cRB6JzaBiEu
         k9sCcMJwxvZUMofdS6lUT4V5iQ2wuP1l0VplfmaOV2eDkw099JRaIs75ad49qgtwj6xW
         CLF//RYJz6YRL+/KU5/YsVR7re1iejGbCbytXzxDsYu44EGt0byRXG1yHFFF9qME7n73
         +Z+r66wIU3nVepnRKZApoKt/qq9EqzReSsJ7cTOhB9vO1G6D5tT6ncf6o660Fa0wB6A9
         Q4Tk+265Toq4330XSzw6oPSZBcO6WDp/2Y17mxJAg/TrOqpHivPgYfgGSm7hDjc8nBBm
         QdKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796459434; x=1797064234;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iuq/KruD7Zp3BVxpimI+IV04UMzPyLoZBjAv0v6NE3Q=;
        b=XXB/Vfwb4BJRWShVomBq4yGH6NdM+1B1JZE7XGmK+qwiJa0ZcUCx1+uSJmGHFwRftr
         S4EY/XZHLUdQYAzv6OQULiCjuPl8db6UoxYlrBLxDo5dHFE25qbyquc5CEeBwA+acgdW
         CkUUeV3Hl6D1YIWyZWDKZzgtEN/pFOZIIT3mep39FfAeZ6/9PaghkLiNO82oKaF2jjSO
         WSlBiKubGzd4Mle9m49WiwCicq1VDTs2gThuoNwG1U7+BPzBwyOKoPM4fu9/WiJDZgc6
         8uNQYFTa4Ib11t9S+iGDb50N+X7vWjTh7KUz6UFtAzSax26OWYcDmoLlV7XHt0vXJdLl
         NYww==
X-Forwarded-Encrypted: i=1; AL+hErH3H9T+H1uHJk194c3F+oQhcW/buNsTojN/vwFJI9B1a30qO3GLfEe+u6QDHYu2MGQ8lKSEWbrcsKiAQmI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+phiZmb9s8EtfXut7Ljw+URX/T8sVr1ZZSk1bwYM6UaNvOM+U/
	i1dvuDPbL4N+5Cgo+1bRVzfzXJ0oOz1ZVWXW1dabF6PuFLikVr1mX/03
X-Gm-Gg: AZFdTZdFbBHWOHZSGXf4iZgg73/EWisr7GTRnAsFwoie97yb5gpbYThGVLEVbqtBrXK
	4flSzZLHaSXmQ0oeF4nuG2Inu80xCWdapk9aZS/s+xItcGpWCNbCsNX/wtowIpt4sOSqi/W+ECS
	liHSK8HfecmuRQEXAiXnvFuy0NHmKKkMji0GHZJ27HSSkTcMkDrBNsb0vXJ6bCvBtIGdgyCnWzd
	ZcFytucqrqVWK67yCwmOVaK4kfqvGu+qJF4W/jqcvwXjn0gq/I+6B3023DN3GukyAM/KkjCS8G8
	UczDWjSjVvnZJ0tkurhclRFpe8/AHFc7QZmnO57y17Qo6LXbwCtcOcjCJ35fWTUhIsHjSjhQO2Z
	a8udNTgMjTwLXLbsoufXPsDXiUwnjU3rgeQTywCvyNpvBUOldh9wt0kWKLaFAN8J7BKcURMv63F
	RbXXtbxnzsoAmbP6XHBCEHlNEZXJP2qFCOFtywdzMhpHVkgKdA7WcawYHR7emch0lcc6bP064P1
	rKk2P0ypryt2vVmYG+XyldR+X+ZzpK92pPgK//76gvn4DkZ2dhcUfe3YDeF1JzxvEo/7ze44f5V
	+6FG75W9JQBrGKF9FZ464pigvs7CcauBkq0CFfH2nVHRUDWQNrOKNCpCh9BM3vDNl55bcmjjF1x
	fqLpgE8RNtAat
X-Received: by 2002:a05:7023:e4b:10b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b5d706415amr3921733c88.4.1796459434394;
        Sat, 05 Dec 2026 00:30:34 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm14499280eec.16.2026.12.05.00.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:30:33 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH v2] powerpc/pseries/hvconsole: Do not read past count in hvc_put_chars()
Date: Sat,  5 Dec 2026 00:30:25 -0800
Message-Id: <20261205083025.2602522-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hvc_put_chars() always loads two unsigned long words from the buffer, 16
bytes in total, whatever count its caller passes. Commit 934bda59f286d
("powerpc/pseries/hvconsole: Fix stack overread via udbg") documented
that the buffer must be at least 16 bytes and gave udbg_hvc_putc() a
bounce buffer. Other callers still pass smaller stack objects:

- drivers/tty/hvc/hvsi.c sends a 6 byte struct hvsi_query from
  hvsi_query(), a 12 byte struct hvsi_query_response from
  hvsi_version_respond() and a 14 byte struct hvsi_control from
  hvsi_set_mctrl() and hvsi_close_protocol().
- drivers/tty/hvc/hvsi_lib.c sends the same three packet types through
  hvsi_send_packet(). hvc_vio.c passes hvc_put_chars() as its put_chars.
- hvc_poll_put_char() sends a single char through hvterm_raw_put_chars().

Each of these reads up to 15 bytes past the end of the stack object and
passes them to the hypervisor in the H_PUT_TERM_CHAR registers. The HVSI
version query and response happen on every HVSI handshake.

Copy count bytes into a zeroed local buffer and pass that instead. This
fixes every caller at once. Drop the 16 byte requirement from the
comments on hvc_put_chars() and hvterm_raw_put_chars().

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    Changes in v2:
    - v1 was "tty: hvsi: fix stack overread in hvsi_version_respond()". It
      copied one packet into a 16 byte buffer. Sashiko pointed out the other
      callers that pass short buffers. This version fixes hvc_put_chars()
      itself, so it is a powerpc patch with a new subject.
    
    v1: https://lore.kernel.org/all/20261205063536.2519566-2-praneethb2002@gmail.com/
    
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. v1 was drafted with GLM-5.3 and checked with Claude
    Opus 5.5. This version was written with Claude Opus 5.5 after it checked
    the Sashiko review of v1 against the source. I reviewed the patch and
    take responsibility for it.
    
    Testing: builds without new warnings with W=1 (powerpc pseries_defconfig
    with HVC_OLD_HVSI=y), clang 23. checkpatch.pl is clean. Not
    runtime-tested, and there is no reproducer. I do not have this hardware.

 arch/powerpc/platforms/pseries/hvconsole.c | 8 ++++++--
 drivers/tty/hvc/hvc_vio.c                  | 4 +---
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/hvconsole.c b/arch/powerpc/platforms/pseries/hvconsole.c
index 8803c947998e..3190cb7f9a16 100644
--- a/arch/powerpc/platforms/pseries/hvconsole.c
+++ b/arch/powerpc/platforms/pseries/hvconsole.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/export.h>
 #include <linux/errno.h>
+#include <linux/string.h>
 #include <asm/hvcall.h>
 #include <asm/hvconsole.h>
 #include <asm/plpar_wrappers.h>
@@ -49,12 +50,12 @@ EXPORT_SYMBOL(hvc_get_chars);
  * @vtermno: The vtermno or unit_address of the adapter from which the data
  *	originated.
  * @buf: The character buffer that contains the character data to send to
- *	firmware. Must be at least 16 bytes, even if count is less than 16.
+ *	firmware.
  * @count: Send this number of characters.
  */
 ssize_t hvc_put_chars(uint32_t vtermno, const u8 *buf, size_t count)
 {
-	unsigned long *lbuf = (unsigned long *) buf;
+	unsigned long lbuf[2] = { 0 };
 	long ret;
 
 
@@ -62,6 +63,9 @@ ssize_t hvc_put_chars(uint32_t vtermno, const u8 *buf, size_t count)
 	if (count > MAX_VIO_PUT_CHARS)
 		count = MAX_VIO_PUT_CHARS;
 
+	/* The hcall takes 16 bytes in two registers; do not read past count. */
+	memcpy(lbuf, buf, count);
+
 	ret = plpar_hcall_norets(H_PUT_TERM_CHAR, vtermno, count,
 				 cpu_to_be64(lbuf[0]),
 				 cpu_to_be64(lbuf[1]));
diff --git a/drivers/tty/hvc/hvc_vio.c b/drivers/tty/hvc/hvc_vio.c
index 14c6a5564617..f385978baa9e 100644
--- a/drivers/tty/hvc/hvc_vio.c
+++ b/drivers/tty/hvc/hvc_vio.c
@@ -110,9 +110,7 @@ static ssize_t hvterm_raw_get_chars(uint32_t vtermno, u8 *buf, size_t count)
 /**
  * hvterm_raw_put_chars: send characters to firmware for given vterm adapter
  * @vtermno: The virtual terminal number.
- * @buf: The characters to send. Because of the underlying hypercall in
- *       hvc_put_chars(), this buffer must be at least 16 bytes long, even if
- *       you are sending fewer chars.
+ * @buf: The characters to send.
  * @count: number of chars to send.
  */
 static ssize_t hvterm_raw_put_chars(uint32_t vtermno, const u8 *buf,

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1


