package com.example.ticketing_system.controller;

import com.example.ticketing_system.model.Event;
import com.example.ticketing_system.model.Ticket;
import com.example.ticketing_system.repository.EventRepository;
import com.example.ticketing_system.repository.TicketRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Controller
public class EventController {

    @Autowired
    private EventRepository eventRepository;

    @Autowired
    private TicketRepository ticketRepository;

    @GetMapping("/")
    public String listEvents(@RequestParam(name = "keyword", required = false) String keyword, Model model) {
        List<Event> events;
        if (keyword != null && !keyword.isEmpty()) {
            events = eventRepository.findByNameContainingIgnoreCase(keyword);
            model.addAttribute("keyword", keyword);
        } else {
            events = eventRepository.findAll();
        }
        model.addAttribute("events", events);
        return "events";
    }

    @GetMapping("/search")
    public String searchEvents(@RequestParam("keyword") String keyword, Model model) {
        return listEvents(keyword, model);
    }

    @GetMapping("/event/{id}")
    public String eventDetails(@PathVariable Long id, Model model) {
        Optional<Event> event = eventRepository.findById(id);
        if (event.isPresent()) {
            model.addAttribute("event", event.get());
            return "details";
        } else {
            return "redirect:/";
        }
    }

    @PostMapping("/event/purchase/{id}")
    public String purchaseTicket(
            @PathVariable Long id,
            @RequestParam String userName,
            @RequestParam int userAge,
            @RequestParam String userPhone
    ) {
        Optional<Event> eventOptional = eventRepository.findById(id);
        if (eventOptional.isEmpty()) {
            return "redirect:/";
        }

        Ticket newTicket = new Ticket();
        newTicket.setEventId(id);
        String confirmationCode = UUID.randomUUID().toString().toUpperCase().substring(0, 8);
        newTicket.setConfirmationCode(confirmationCode);
        newTicket.setPurchaseDate(java.time.LocalDateTime.now());
        newTicket.setUserName(userName);
        newTicket.setUserAge(userAge);
        newTicket.setUserPhone(userPhone);

        Ticket savedTicket = ticketRepository.save(newTicket);
        
        return "redirect:/confirmation?ticketId=" + savedTicket.getId();
    }

    @GetMapping("/confirmation")
    public String showConfirmation(
            @RequestParam(name = "ticketId", required = false) Long ticketId,
            Model model
    ) {
        if (ticketId == null) {
            return "redirect:/";
        }
        
        Optional<Ticket> ticketOptional = ticketRepository.findById(ticketId);
        
        if (ticketOptional.isEmpty()) {
            return "redirect:/";
        }
        
        Ticket ticket = ticketOptional.get();
        Optional<Event> eventOptional = eventRepository.findById(ticket.getEventId());

        if (eventOptional.isEmpty()) {
            return "redirect:/"; 
        }
        
        model.addAttribute("ticket", ticket);
        model.addAttribute("eventName", eventOptional.get().getName());
        
        return "confirmation";
    }
}