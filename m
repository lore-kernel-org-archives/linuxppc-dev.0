Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25B3606A333
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zPSCwN4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrqK6rSBz2xSS;
	Tue, 22 Dec 2026 21:25:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935117;
	cv=none; b=XlkpWXgMgeNVeSiUTN5mb4CTUH9/DVsLV2icIT3JB04AbSXHmEhqFdz1puj3Kk4aZMBcdiVeTNFIByAZtX7kKakJ8X/BUtUa0UofccvzrehmOswmtk91jiuHYFa3k8J8vNz6W7s4jL9S/D1Tp+joREiSNoroNn7BOZ/e2GwmLzwV/CKR1fszvZQFLKpKByjs+8ybrzFhmvb5HD7SujzT6xh7c8XoZO1Odg4WkVWE70tH1lp15aMMIDR3sLVbhlqjVkv7rRd7UVTtRE76A+yoLW16uL4E2L7XyfRVw7wHTjhCyMkFBWQ2Gfp1DadP0rD7hvwhKrbssK87Z7BCzEAKvA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935117; c=relaxed/relaxed;
	bh=DZKddeN1a3vdZzrFIU8GadKPt9AEDqTuCkZyOpWOLPY=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version:Content-Type; b=jNJVw5MV8sxLE8Vlu3gsXic0JCclimnLrpMNw+JtHOqVky5XteoANFE95HcNR40Qky568sXDspuy7SE/hjjPDsdLvzI2GSJiS6J+AfnkJtI/tTkDcg/lcSwkfNdhn46WAQpZJ911THwne6FX+3uUVoMbgDJHRYiXSspLii0qdg5+eL/VLLqVPJvNVMKrAZns5bU8ON8lExumw3N21txr2rEXehzqmd7p1Cfee8TPVHkhJiySuXLuuunAm5LJMNKiGw/tb1lh+/xR7XYt776yJhZUBJSqSjhhdaGGaJQ5XAwHRYX6aaE42LPwATyYi8pK9MHnj2ZaplftuYGhxl3Mqg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zPSCwN4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52b; helo=mail-pg1-x52b.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zPSCwN4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::52b; helo=mail-pg1-x52b.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52b.google.com (mail-pg1-x52b.google.com [IPv6:2607:f8b0:4864:20::52b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrqK0xbsz2xDD
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:17 +1100 (AEDT)
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce3f051738eso409099a12.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935115; x=1798539915; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DZKddeN1a3vdZzrFIU8GadKPt9AEDqTuCkZyOpWOLPY=;
        b=0zPSCwN4NcQAigdcK7gS1Imz2fcC4l0g+WlSWr/lyXogJPCp6ImXQytn8XhYs8vjHZ
         OHOUm4mizYJnUiEUcgP89RMDOfj5DyRe+GLlFDPgEwhvdi4to0kvTq0JPJ94uXFcjBxh
         k2mCF30SLh76rfS8ZVETQ3hgfEo1J6fA2iuXc8psTStJEQ+nhqRka0VwToVCJ+SaM11K
         12jfiBxJMPIvB0apyrfXLdbE3ZBzTzCVRHL64wIRMFREfYTCTLAEa8yUqpirdCwNTtYW
         Klr8yijcN+SvbQnnvncHdnRE3dg8MvZhJHa2URPnQ4YCMfjlhQLvPwaUsgdZhByxCD82
         O4eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935115; x=1798539915;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZKddeN1a3vdZzrFIU8GadKPt9AEDqTuCkZyOpWOLPY=;
        b=x+VUaZkKHGbgfXmHqPH/zaHDp6f1JyE+yjxlW2De5eeqfW2ikCxc6/Cd83m8Z1qX7R
         UZ3EfeGvVvHHXSjyPHN/h3wdnmTPhdEKN4pyImm+ioI1BQvjPk6gf+EiKYL/2FXbgHnV
         ci/krGvOlsQhE5FUT5nNVvBN7oPvGOGf+nwIKMRkzElt0TGleHwk3FZPsIQiOJfyXwL6
         1CnneQXMJPuawH+94qpNd3CEeW6V7ng4Q5P9W91SBTL8qFEqVAaJpU6tGC+1Q0VelSve
         kDlQJfkDgCJfoyvt22rw+LHDBJp2OklMW60SQ/2R4kgovWkEtFvmQMU0KrB6/zNj4cGZ
         Sp5Q==
X-Gm-Message-State: AB4q+uGHa/EO5duHSt3nfxT+5QR2qf4/86OdrcDp5QFjKBT0EAvnFsP7
	QSyl0dX1xJ2Eqavv8T1TDX+nhuOhIpaIHDXR3BxcF+zSfk5MvyxMzSFhuooFaw==
X-Gm-Gg: AZFdTZdWTHRLn1JLWRIfVvAJ+9398Typbtto6BdTezbXheviwg+uTBH/EyJUrMtelgB
	SqtykUOPuIQTyquIia1aHmIDIbln83IyHsvOKDliEXzsEq4Y1JVq25P8xvyKJYgjTu+OruGcZXv
	XphllFjHs85XjQiX9Ycg7jxoPhK0bA3Xrvb1toqA50r5IIGaDsBf+eJtsMfAsx3xg0jcn1ajHsa
	FxRmv+Tu1bugXd3itGb5Lgd8YmyzVTZSyCBzB8nlJcBs55Tm8TrC/adiKYiGsGCWL2pufLwV7FH
	sqorVbbNaZUU1qjoVwS/qqmlS87c8fiDS101rY0fJlc+/6NZVygYdA0iLWP/kpW9gnvAucLfIqR
	BBNoOgacD9EzqqKTSNuGlAcQA00kpJky4Dj5N83JgiOU2TGuI/TjqVHPtpD5qiYRHOaaHBHld6x
	Zcz7qZi3F9/UbwEhcJhh28n8NMndYipLD0k7me66Ljm7LDnViZtgBsVw3/Jq1XjVBYPsCxFk/ba
	G+RU6NfpKwAtYW2vVE5IQvuMjVLQ8fGsdKsUYL5ur2tg7LbeFy/bRJjM36V6sEoBdr2tMUmUW08
	gqT14O4toAlIHuhpIQ5KNQpPSVNETrCrf8VBsFGajGml0iRP2dU0DPY=
X-Received: by 2002:a17:90b:4ad0:b0:3bb:734d:912f with SMTP id 98e67ed59e1d1-3bbbb48b4b1mr1543167a91.15.1797935114773;
        Tue, 22 Dec 2026 02:25:14 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:14 -0800 (PST)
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
Subject: [RFC v2 09/15] pseries/papr-hvpipe: Remove dead code and a few misc cleanups
Date: Tue, 22 Dec 2026 15:53:56 +0530
Message-Id: <2b196ee193b6405e2957a4f1315dcaa7b82fc68d.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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
  Remove the NULL checks - which was anyways dead code.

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


