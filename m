Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F7C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbPapdw0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTSd01kyz3bbx;
	Tue, 22 Dec 2026 06:52:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882768;
	cv=none; b=Hw9HVavwFZb++sttlew0iAUd1vpI9a2skzcB2P8wKUnS0uVGZwfYWgEJHmDS6SKjlg2aafQSBJMzMBtIVWA9v/JwwXi4weYAw9C/Ye14bxsl4aFhyExffuM+uqZdr7ypJa3lgdmwY/1devf7Nc+5q4DJfd2P/CGORCGkDSiT/+No3wPKQTkyIR7DMGlXr8g1/zSlxxmAuknlsbhFIl60hKPDImVPwd4MtMCU4jykMCgwnUGqcrrnxFW5JVdz2EMrd/T58NKZfw0y/iuILfrlQKQn2zL2LciKSzlOYaPGE4ShOb8/IA4qakLq4w0cDDXccMuY8WTE0RYhTlJhj90J8A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882768; c=relaxed/relaxed;
	bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=gIzKqUQltNryj1jaTziSJ0FCB2dw2QvPo/EfJ71zWcV3/R5Gydt8aKEBeHXAMEiEwcBvxEjS9DBqXCFaJE8o654yTqanYPcWxuB/DP1ztQ04uIYidelE/pKMaGEUe84jPKax07V27k9xK2hYDe/JxQmZQwa8Ipd8227O9xvHpFb4xXxPw87Mjpl/Fjkx8u5HzU/HzmpweJUQtS3KyzcKy8rYB1OdSkmu7X7477R+Mk4ZhxpSYp9psxwOonCJ8+1GORY+vNOIK01Z6yIahzqgM08FmJ+Z7xbIFmuPaAyToD3X3MmllRU/V3++NTUjFXhR0ccYs+BpPcFyubVk6LkCmQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbPapdw0; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbPapdw0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102b.google.com (mail-pj1-x102b.google.com [IPv6:2607:f8b0:4864:20::102b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTSc32gZz3c4l
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:52:48 +1100 (AEDT)
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b931543721so3261a91.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882766; x=1798487566; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
        b=gbPapdw0lyQHoMNR6dBqJWksYOZFKyGlKCu1MJU+EaEIFwqd+YmFZGaoXi+7jtMb00
         My0idNKBPPfz7sQRhb4N6OFixrMbu1b52dy+PMi7KO786KDAWvHqPMs763vVfYoONxt3
         SoSDbf3MdidMsj/A7q9vPXbY/Q/XnQ8K+QfJColuVe9v86i8zI/1RkrhBB7fVA3A+MX7
         yz4lx18pDl0ztg9mDhvTPQ0vFpkFYzpW1IkdgZtZgjDimrRybaMwp6UeQlAKA9DY5Vq2
         FnWLiQbY7nyjxmS5LULDO6Wxz8qL3ctFaquvcfoGNmfaLSxULnOgFTMfqgRVdBV6ly0f
         R7UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882766; x=1798487566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
        b=i9u4myhuvIrD04nB4kqe5jlrxj7UvpPZ+IjZ7fXIrO9qNRUu1vzxhkxgCere4Gz3+r
         3KgZCjQiB5YOVzbcYQ1TrLvFEIFl3fjB72J3G6nudZqkxyklp45+suBX4CEWwxNhYHuL
         r/DuiubmlwczH8Dy2Nq30G6KtH574JP9o9x8O+jDLTlmE1LwCIp5vJMtS+ioBJJPxacc
         7mFhITyIPrPxIEenoxDNHDvOXxXWT+e+jvPbbAhCbhvjmfUX7ByOaUnyrtXIo/he629l
         /aVG43Vdxfw+22yk0xVP7vrvzuwuihkXa7PDiBziOqGFyWYBr2+grXXFFLaqFcr+NIVK
         F8YQ==
X-Gm-Message-State: AB4q+uFkHZFOhzIZmQiKNucXlkWI5vzeHj7a4NTQdiNAi/rcCEqhkT/d
	9iPu+AiaZvYoUBm0yHNi41Ef0jc3hL54pWYz/D7RPxh+k/Cg/MBAkzZBNQ7l/Q==
X-Gm-Gg: AZFdTZd+pWw31sXvxKj6mLr3f1vbOHjVXFwxfL2bWnynoKvhe14BhCo69Ajf/RDcJg1
	xclaWcKGlQ3lqPWXyBr2pAjIqtJQ21GL3oYbwUVnjqh2eS8nG6julMJkklin24lWgq/qJyDA+Ld
	M71zNCbGueV88LZrDeMVFrnBgdEto1vOPvQnigXGLjGhSmlvqW+zwPVDjY7JoKxhr0w/e2y2IbP
	+GH4LCuVWZcfG2AOYqsqNMHkEJgJvvJTEItPEiOj81nkOSIVdjSpQBkBVoQsHJDGQXlpBGU4FEb
	E9CxzHnwYlZP7+3v1YKCSq4nztm/tQvvddCeVfHlJeGK0O0sN1ns2wGmVoYidIFtcE8592rdGn9
	yh1I2jkt0DuYbugP+eocKcU7yO1EHVIOYbKHWtkmzhk2//3tXgJ/Q5ejoSdrpaytFKtIzuyqTDq
	D1Dr7MOQJTQBvAdQmXnakHqkTodh2XnvX1EdU0WRPQuRnxl+/ZIoVQxfQYXk8PzrgRoesp7as6z
	vzV+qxPBVqp2GqWUeHJQQqzWFKChYjRgmU5Tyh6qD0HRrmPpwJJ6XmByzk9dVuFeRUTcivsPdRJ
	iwgVgirLF/AX+SEJMcoQkaw+1vJ9nd9Q8er4pqMmDw1nsDQqp5HFh0U=
X-Received: by 2002:a17:90b:4a0c:b0:3b9:c2ab:5f7c with SMTP id 98e67ed59e1d1-3b9c2ab5f9bmr5944081a91.18.1797882766156;
        Mon, 21 Dec 2026 11:52:46 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:45 -0800 (PST)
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
Subject: [RFC 07/10] pseries/papr-hvpipe: Return -EFAULT from write() on a bad user buffer
Date: Tue, 22 Dec 2026 01:21:17 +0530
Message-Id: <73925ead1181b7ba53c86b3bea7ce8de4076e9e9.1797881986.git.ritesh.list@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write() which is given a buffer it cannot read from, should fail
with -EFAULT. That is the error for a bad address and it is what
read() of this file returns in the same situation.

But papr_hvpipe_handle_write() returns -EPERM instead, which wrongly
tells the user that the write is not permitted.

Fix this by returning -EFAULT.

While at it, keep the return value in a ssize_t. It was an unsigned
long which also had to hold the negative error codes.

Fixes: 56dbc6678bbb ("powerpc/pseries: Send payload with ibm,send-hvpipe-msg RTAS")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index dc3dad5205b0..8f9a7c11ae16 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -257,8 +257,9 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 {
 	struct hvpipe_source_info *src_info = file->private_data;
 	struct rtas_work_area *work_area, *work_buf;
-	unsigned long ret, len;
+	unsigned long len;
 	__be64 *area_be;
+	ssize_t ret;
 
 	/*
 	 * Return -ENXIO during migration
@@ -329,7 +330,7 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 		if (!ret)
 			ret = size + HVPIPE_HDR_LEN;
 	} else
-		ret = -EPERM;
+		ret = -EFAULT;
 
 	rtas_work_area_free(work_buf);
 out_work:
-- 
2.39.5


