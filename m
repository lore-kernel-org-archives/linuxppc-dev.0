Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC84606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8K6y0XR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTSm1MStz3cQq;
	Tue, 22 Dec 2026 06:52:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::435"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882776;
	cv=none; b=lIQPOSK4JRtGfi1JCruJ0oUSGpNGbkJQ5i8Bk9jWxFTR75QbKu4XFXF/Ul/LpWMTLA0O6s7E9l2T+qab4g93cYQkTeBpw/p1Vk/aUTltI+3uqrGS68h/h1BnJOCdaO7lifhPvtge0vEV3pXsGMkL89SX2rCy9FKyDWwxDY11MNfFXHmBh07/DM1LMF4iSuFDCVAyqiEUoLq2CPfSgTxDVuWzJAJiPoC3Lhyzuz8USkFK19UAglHkP0EQCFiaV3OmUOIZ52YODNWe5LlntPJQ40dEd71iabO0l6mJKifSTeIyX439QS5uC7FHsoVWZe4HN8SnhWSfpZxOKMlWI2NSfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882776; c=relaxed/relaxed;
	bh=Gm2NgjrXkUo32sO8Thah1r4LnI4gXqmlshtuQTucB0o=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version:Content-Type; b=E2SvV1dE5h0UB4VpolyxeSR12YGKdK33Cxh3EFzvJCaJtKKNUFgk6uKWyzRncYd71HY8tjkair8cp7uFOcns2lRVhwvC0rGdyZiKtwBrqp6O2WGBH5qsiIEDKPZhAvGe8YoZ1GPTwI8uQIGmXSRA0Ft55e2+0I1sMEkz4BCXMaekWLXwNe+kji6hV/rA6LY2KIwWy49eSWX6wbZnISJOCpjr6yBCugp1+Zr1qYNuIb6SWuLX1D/okEMg1M+HG2hzOy/onn2zoD2k4HVj4Oe/PBEjqi925sqCGr/wwoyKDgO7CwLd/n348SEIoApJhTt532JnVrP6we14jwxe6EVmiA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8K6y0XR; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8K6y0XR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com [IPv6:2607:f8b0:4864:20::435])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTSl2KP6z3c4l
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:52:55 +1100 (AEDT)
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso303763b3a.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882773; x=1798487573; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gm2NgjrXkUo32sO8Thah1r4LnI4gXqmlshtuQTucB0o=;
        b=q8K6y0XR86g5WPMCs8/4iWfzj7CU8vu0BWft/Mvx9qLRiWKHt6/obuKe4T4PTKqLMR
         na/Z8pItzWykfdlVcygiI1BdbzwruIfIR+omqpgAyhwrp5C8VtoqCVFMAfJNe5DNXmwr
         31Tj+eIkHxCUugBepzaJj0lCmVF5ARijYBye7CSpmHQxtF3cdcRdvrVprtYFYkqvITtJ
         xK6EKOA7oVNhkGQbXYqCx0OcCF4CbHx6M9AVZmqBmHG3VVsB+AJGlJCv0BR33iSTH8Lw
         SK0jUsgp/DVmmy969+/60dj4ik1yElLAeitUSaD2qmaDud1R7VTsSmll94KAojcQnms3
         XC6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882773; x=1798487573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gm2NgjrXkUo32sO8Thah1r4LnI4gXqmlshtuQTucB0o=;
        b=wXJDCs8yMcDHe78Q0Et5AfDZQTfA3HlQmw1SwFg1gx9UQVJAvDFMdKgkY2Sd+27W0g
         CN0sn0WO+etcD43lrgMr5+iczO7ltGdJzEguSh4n/Kj4aOFx0DE4nVdq29gq6C4DuoZ/
         VjiDbkb+67Mw9Npd05axFkDmFHC1MtbYeMeBag+FUF5Fjnl6PAyfzoBRz+MiRvGuB6Te
         Ig6vum0iPkh8QgYNbcQPVTAwVnAzhLsnUzwthg/XuOXmh7KD1fmaJgfqkhLf5z6aGRHz
         RkE50I0wp8vaS3d/Oxi6ZO1ulDFukQDOzkysZavSZjd1D7g7HbiTcL4+fumaURcYl02O
         Ld7Q==
X-Gm-Message-State: AB4q+uG4+/3L1LbHI+xsGol7K5emJ/pPxmld3EWk3kBchIo3HyJBil+s
	o1i5KssDPV6Ga7HnvIKybWvXcc+ivo2zrxweLzolPbRluwcuuoXEWQr0PWnNNw==
X-Gm-Gg: AZFdTZf+sZRZBm+TkM/6yCqNCkbZP2ao0WWK2HDNAf35yyWvJ/X9wvSaqiVxZtOUP7K
	wmPdFeVaXBwgEHimlOBEQjLbULbIvEmrJSa20htYHCxKp6/qhechdq7DRgrrba2MbwpHUQhGhma
	6VGwqupAff3sV0Bnn5v+jengUqYULiVtsJbEErgVOrqxYv1sm1c0sV0R1ovLFRSupOAlv2HaADQ
	dEWspLaOqpdpyqTksWUqb05yx9tEnmeoBLlvN7yxSMCyJWw1vhVLz1nJePhKC/BZQ6Sycvt3qzl
	nCDRtP496Hyrh6BVJhfaHxAw5prr/Op8RfcWMDaHehz3NWMhC3giI0iNG8BTOTvlbTdDNoIp096
	CBzFpkCp527DWHvGoGaoK4+Vd5LMNL+IJVrRBw9Lm7w+sLUFn00SFtfVljAw8qgf6jqaPouXd80
	lochMY8zFEOp1TPgVn/5/ur54QxrlOl7HGtUipeLmSwhCkbC4KHf7uN221p6NlNYUjduIkTLehX
	jG1WuY9siQpYsDdfZthDrEIRySIthbrnEq697e43Q1/nTut+ImdoVaarRVA1O/kLa6OVUpxVlzF
	2arkG3fuyA2NuVotzTGyKU5QK2+a5kDc6YLUXaPZP2kcCoqe/wPZBTQ=
X-Received: by 2002:a17:90b:380b:b0:3b0:a1c6:95ae with SMTP id 98e67ed59e1d1-3bbada0cc4amr488801a91.31.1797882773284;
        Mon, 21 Dec 2026 11:52:53 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:53 -0800 (PST)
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
Subject: [RFC 09/10] pseries/papr-hvpipe: Remove dead code and a few misc cleanups
Date: Tue, 22 Dec 2026 01:21:19 +0530
Message-Id: <b570eea7c0ec4be8755f652a65954bd243211122.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Small cleanups. No change in behaviour, apart from the rate limiting.

- rtas_work_area_alloc() waits for memory and never returns NULL.
  Remove the NULL checks.

- Make the work item static instead of allocating it at init. The
  migration handler now looks at the workqueue pointer to see if
  hvpipe was set up.

- Move two structs out of the header. Only this file uses them.

- Drop O_RDONLY from the flags of the new fd. It is 0 and does
  nothing and the handle is used for both read and write.

- Fix the error message of the send call. It named the receive call.

- Ratelimit two error messages which user space can trigger at will.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 59 ++++++++++----------
 arch/powerpc/platforms/pseries/papr-hvpipe.h | 21 -------
 2 files changed, 30 insertions(+), 50 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 4151ca345d6d..8841286361c6 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -20,12 +20,34 @@
 #include "pseries.h"
 #include "papr-hvpipe.h"
 
+struct hvpipe_source_info {
+	struct list_head list;	/* list of sources */
+	u32 srcID;
+	u32 hvpipe_status;
+	wait_queue_head_t recv_wqh;	 /* wake up poll() waitq */
+};
+
+/*
+ * Source ID Format 0xCCRRQQQQ
+ * CC = indicating value is source type (ex: 0x02 for HMC)
+ * RR = 0x00 (reserved)
+ * QQQQ = 0x0000 – 0xFFFF indicating the source index indetifier
+ */
+struct hvpipe_event_buf {
+	__be32	srcID;		/* Source ID */
+	u8	event_type;	/* 0x01 for hvpipe message available */
+				/* from specified src ID */
+				/* 0x02 for loss of pipe connection */
+				/* with specified src ID */
+};
+
 static DEFINE_SPINLOCK(hvpipe_src_list_lock);
 static LIST_HEAD(hvpipe_src_list);
 
 static unsigned char hvpipe_ras_buf[RTAS_ERROR_LOG_MAX];
+static void papr_hvpipe_work_fn(struct work_struct *work);
+static DECLARE_WORK(papr_hvpipe_work, papr_hvpipe_work_fn);
 static struct workqueue_struct *papr_hvpipe_wq;
-static struct work_struct *papr_hvpipe_work;
 static int hvpipe_check_exception_token;
 static bool hvpipe_feature;
 
@@ -153,7 +175,7 @@ static int rtas_ibm_send_hvpipe_msg(struct rtas_work_area *area, u32 srcID)
 		break;
 	default:
 		ret = -EIO;
-		pr_err_ratelimited("unexpected ibm,receive-hvpipe-msg status %d\n", fwrc);
+		pr_err_ratelimited("unexpected ibm,send-hvpipe-msg status %d\n", fwrc);
 		break;
 	}
 
@@ -210,10 +232,6 @@ static int hvpipe_rtas_recv_msg(char __user *buf, int size)
 	int ret;
 
 	work_area = rtas_work_area_alloc(SZ_4K);
-	if (!work_area) {
-		pr_err("Could not allocate RTAS buffer for recv pipe\n");
-		return -ENOMEM;
-	}
 
 	/*
 	 * Recv HVPIPE RTAS is successful.
@@ -234,7 +252,7 @@ static int hvpipe_rtas_recv_msg(char __user *buf, int size)
 		goto out;
 
 	if (size < bytes_written) {
-		pr_err("Received the payload size = %d, but the buffer size = %d\n",
+		pr_err_ratelimited("Received the payload size = %u, but the buffer size = %d\n",
 				bytes_written, size);
 		bytes_written = size;
 	}
@@ -309,19 +327,11 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 	buf += HVPIPE_HDR_LEN;
 	mutex_lock(&rtas_ibm_send_hvpipe_msg_lock);
 	work_area = rtas_work_area_alloc(SZ_4K);
-	if (!work_area) {
-		ret = -ENOMEM;
-		goto out;
-	}
 	area_be = (__be64 *)rtas_work_area_raw_buf(work_area);
 	/* header */
 	area_be[0] = cpu_to_be64(len);
 
 	work_buf = rtas_work_area_alloc(SZ_4K);
-	if (!work_buf) {
-		ret = -ENOMEM;
-		goto out_work;
-	}
 	/* First buffer address */
 	area_be[1] = cpu_to_be64(rtas_work_area_phys(work_buf));
 	/* First buffer address length */
@@ -335,9 +345,7 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 		ret = -EFAULT;
 
 	rtas_work_area_free(work_buf);
-out_work:
 	rtas_work_area_free(work_area);
-out:
 	mutex_unlock(&rtas_ibm_send_hvpipe_msg_lock);
 	return ret;
 }
@@ -516,7 +524,7 @@ static int papr_hvpipe_dev_create_handle(u32 srcID)
 	spin_lock_irqsave(&hvpipe_src_list_lock, flags);
 	if (hvpipe_find_source(srcID)) {
 		spin_unlock_irqrestore(&hvpipe_src_list_lock, flags);
-		pr_err("pid(%s:%d) could not get the source(%d)\n",
+		pr_err_ratelimited("pid(%s:%d) could not get the source(%#x)\n",
 				current->comm, task_pid_nr(current), srcID);
 		kfree(src_info);
 		return -EALREADY;
@@ -524,7 +532,7 @@ static int papr_hvpipe_dev_create_handle(u32 srcID)
 	list_add(&src_info->list, &hvpipe_src_list);
 	spin_unlock_irqrestore(&hvpipe_src_list_lock, flags);
 
-	fd = FD_ADD(O_RDONLY | O_CLOEXEC,
+	fd = FD_ADD(O_CLOEXEC,
 		   anon_inode_getfile("[papr-hvpipe]", &papr_hvpipe_handle_ops,
 				      (void *)src_info, O_RDWR));
 	if (fd < 0) {
@@ -675,7 +683,7 @@ static irqreturn_t hvpipe_event_interrupt(int irq, void *dev_id)
 		 * be blocked.
 		 */
 		if (hvpipe_event->event_type & HVPIPE_MSG_AVAILABLE)
-			queue_work(papr_hvpipe_wq, papr_hvpipe_work);
+			queue_work(papr_hvpipe_wq, &papr_hvpipe_work);
 	}
 
 	return IRQ_HANDLED;
@@ -736,7 +744,7 @@ void hvpipe_migration_handler(int action)
 	 * HVPIPE is not used (Failed to create /dev/papr-hvpipe).
 	 * So nothing to do for migration.
 	 */
-	if (!papr_hvpipe_work)
+	if (!papr_hvpipe_wq)
 		return;
 
 	switch (action) {
@@ -788,12 +796,6 @@ static int __init papr_hvpipe_init(void)
 		!rtas_function_implemented(RTAS_FN_IBM_RECEIVE_HVPIPE_MSG))
 		return -ENODEV;
 
-	papr_hvpipe_work = kzalloc_obj(struct work_struct, GFP_ATOMIC);
-	if (!papr_hvpipe_work)
-		return -ENOMEM;
-
-	INIT_WORK(papr_hvpipe_work, papr_hvpipe_work_fn);
-
 	papr_hvpipe_wq = alloc_ordered_workqueue("papr hvpipe workqueue", 0);
 	if (!papr_hvpipe_wq) {
 		ret = -ENOMEM;
@@ -820,9 +822,8 @@ static int __init papr_hvpipe_init(void)
 	misc_deregister(&papr_hvpipe_dev);
 out_wq:
 	destroy_workqueue(papr_hvpipe_wq);
+	papr_hvpipe_wq = NULL;
 out:
-	kfree(papr_hvpipe_work);
-	papr_hvpipe_work = NULL;
 	pr_err("hvpipe feature is not enabled %d\n", ret);
 	return ret;
 }
diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.h b/arch/powerpc/platforms/pseries/papr-hvpipe.h
index 4bdf7bb2fc4d..b69c3b24be07 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.h
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.h
@@ -16,26 +16,5 @@ enum hvpipe_migrate_action {
 	HVPIPE_RESUME,
 };
 
-struct hvpipe_source_info {
-	struct list_head list;	/* list of sources */
-	u32 srcID;
-	u32 hvpipe_status;
-	wait_queue_head_t recv_wqh;	 /* wake up poll() waitq */
-};
-
-/*
- * Source ID Format 0xCCRRQQQQ
- * CC = indicating value is source type (ex: 0x02 for HMC)
- * RR = 0x00 (reserved)
- * QQQQ = 0x0000 – 0xFFFF indicating the source index indetifier
- */
-struct hvpipe_event_buf {
-	__be32	srcID;		/* Source ID */
-	u8	event_type;	/* 0x01 for hvpipe message available */
-				/* from specified src ID */
-				/* 0x02 for loss of pipe connection */
-				/* with specified src ID */
-};
-
 void hvpipe_migration_handler(int action);
 #endif /* _PAPR_HVPIPE_H */
-- 
2.39.5


