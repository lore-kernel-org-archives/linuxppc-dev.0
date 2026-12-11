Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AF7606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 01:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQM7qkCs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlt216bbsz2ykn;
	Fri, 11 Dec 2026 12:55:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::72a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796954121;
	cv=none; b=KdoTlCmtDXHb7thianbVynKquJ5c9xwV4OJkyGu+icxX0Xt8HYJyYBOl/bhggVsL1xSP6UQYyxPOKOoFlfeKYK1Wubl2hs1ngwVT4jymNK5gaYURfAnvrflRzRQ9+MPK2hAb9qXDucuy4rMQL70PtP8FEGw/YyQO9Ee9+y1tSNiTh2o5zpuMLVPc0CIiT4iNDk/ZmLXAmweq/gDqKlUtJCbIjohbKQaktvtjef+6sCBB6p9mz+u9uerw7Poc3PU2Wgh9yMbAz8TOw/JdfbkBmgmd7Ntw6zRmvLvQMkiH+rkDaTz5NlWg8XNk5BIqLtthaij6RB2M5vKS9ocMXm1cFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796954121; c=relaxed/relaxed;
	bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=cF+ZwUXp6m6Pej0dXANfLxJrsS/BJBVvRXX0bKaV/s6OvNedM2Gn+7Er3k6rSYlO7yiltfDi9N5eFAVi2K6E+EmSbOeZoIoJhT6I5zlcnzCEI7nCsNNOYGCwqJd3prYoIfCme6QU8o/S0hAJ92Vn0h8kDLDw069JQtsHN3VKh9PfRcQZFlUUHTY/ie0vHTV6OEQNYXSgLOu6mYlwNp/ygjVoZ15AKilMQmpig1ItR9ootKzKHtZU2kqCzLHmdBJHP/7L4c8f7oktZIKcPVrP4OyPx0GqnA6G63OMy4iAzEjRSFjKO3wzuHBrMf9IDigzOwKt2jwlImBEpvnhEMSFdw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQM7qkCs; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQM7qkCs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72a.google.com (mail-qk1-x72a.google.com [IPv6:2607:f8b0:4864:20::72a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlt210bxMz2yYY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 12:55:20 +1100 (AEDT)
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-94965745d92so18434985a.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 17:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954118; x=1797558918; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=NQM7qkCsOWFEjS3AHxeiRKxZGOr6gwfSnaTNMxG/eV0msx0/ia0q14qpjB0KfWTp6b
         VObly69gt+26dDmSpfa5jBB2sFG4RrBj0sTxP0vZtLhzUjIBLXrCkm/i68Xzq70+2a8k
         8pdCmXjQE0TXrAa3X+e3q/Y3SXq27KoOA4+NmuK31529/N0uqQFZSs6AsVCWDEC0ApOr
         zqjy2VQxem7Lqbyq6RLaD//zEytyQi6+mu8qYYBqpagU5Qc0H9lPAZ81QaBAGc1pzZeM
         ZxK7362ZAtPndBfoT067jrQaIMFnwW8G47AIzCJPU2/kd3sIrlc0G0rO0Vj26eM2gsXB
         XbcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954118; x=1797558918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=Mj8V0i9gx5vd/NE+IZ7XkbEsLEk2FxyWv+uHZ4Gzl7c3yG7whmwpgVU45pG1kUt063
         df/+PMaF7K6+/B5O2r4lgM7aUFHv4lxeK3eA5EJCTjuTkMpg9ZQnjDRJbyAv8ItfsvlS
         PjnKkCIWmkPBVtZwg8m/WYkTm4mi0W20rI99UCocXnVSO74yDaNo/vaxafGvjHsOHqZ+
         fxn1yenoaEOwm1ZvQst1wi0wiRwxh2oXFPlUPlAerBe3t8yT0WlHhROcnfzGq1bXsQ1y
         bCKlZVt1iouff/u8BFK6uMD1XiRdmH061Lrv8XvALA9L5vLxCtT0w5xRUMjl40zcBnXl
         WzqQ==
X-Forwarded-Encrypted: i=1; AL+hErGTXqr7jExWXxQ4/DIeaZaU1tyWwg9WRvnKNMvi4ox+LZhwSPejcX/TDfphpHm2JFxqB17k1rYpmEXGYoc=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+RGkFxM1VKen6HBnQR0O7ytgGn/Qklm6LUDAyrtqNzBD/rAX09
	ldVndbrSQFXMP4VOruw74tAWb9nYyVnQHd1qkwTPQRzYyxtQ5Svas+6G
X-Gm-Gg: AZFdTZfvrEqdx9yGiCCoEJyt9gVOxZLv4ksKIWolR2XgYq1bKietz55alIcIwpg+rzO
	7v3A88POrchMWRsF7ZAssIYiS5cx9HBTFUfd57ftwttQm0Et/Kg7OYgYQ1wCAAJB6FskGCtyfoE
	DmMtmoOW4CFFZlaC6RWxGJIFFPkGpGOY3QpulqHI2AuBJG7ygW93SZ5+b+1P572knOZ0KznMECz
	OMSeZVC+9C34QRK/Yo+uXZx9Ot5Rf+Ffp1qfikkEQDymvyp4TWGomZIIXoSk5UORfq21zyxxb6W
	CU4zhJha9b+yjyClmftKSVaQubllt0KLi0p1QYQZUuvvQic9Vgqw9e+tdwDpzxugEf/A6ePxg20
	j7OurlhTMcpj7pXEk/OEpeydCbuDCZ6zkD6es2hrbJxdcOY5L0sIRn5xcHyPbi9mvS0b10Utk5b
	it2kAm9m7Vq7d0xOj7QQhzUC/2oyNKaDp1csdhrwiHO1J+pt0ZxR6xv1/zZHNB1aMy/1/hX0jVq
	hG/oaNof6Z5GGyU+WG7gho+vxf5qGqZIM2TV9Xg6I3GLVH0Ed1AWXqarNee9TbrOECyVbiH0vXT
	hNQmfCBUTN22a2ixu+BYJWflUNcYNqLC95Dhs2PqHMdTKD3qqdDUTVAjPbBcUT7xX9ntrzBpqTN
	FNP5sCFmSeF/gUPl1O2pVOgxQV+0UZ70D7yuTPuFifOg6Bzmx59M1Ug8=
X-Received: by 2002:a05:620a:1720:b0:944:6d8:9c52 with SMTP id af79cd13be357-94ae6db111emr159348585a.57.1796954118545;
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v3 1/2] llist: add __llist_add_local()
Date: Thu, 10 Dec 2026 17:55:01 -0800
Message-Id: <20261211015502.55084-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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

__llist_add() adds an entry with two plain stores, which the compiler
may reorder.  That is fine as long as nothing else looks at the list
meanwhile, but not when an interrupt or NMI handler on the same CPU
walks it: the handler could reach the new entry before its next pointer
is set.

Add __llist_add_local(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.  This orders the two stores for code that
interrupts the writer on the same CPU.  It is not a memory barrier and
does nothing for readers on other CPUs.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..705c7dc7c14a 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,28 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+/**
+ * __llist_add_local - add a new entry to a list that same-CPU interrupts walk
+ * @new:	new entry to be added
+ * @head:	the head for your lock-less list
+ *
+ * Like __llist_add(), but @new->next is set before @head points to @new, so
+ * an interrupt or NMI handler on the same CPU can walk the list if it reads
+ * the pointers with READ_ONCE().  Not safe for readers on other CPUs.
+ *
+ * Return: true if the list was empty prior to adding this entry.
+ */
+static inline bool __llist_add_local(struct llist_node *new,
+				     struct llist_head *head)
+{
+	struct llist_node *first = head->first;
+
+	WRITE_ONCE(new->next, first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+	return !first;
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)


